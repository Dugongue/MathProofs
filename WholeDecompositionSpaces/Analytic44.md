# A signed Grothendieck gap without correction for families of local projections

Write $S(A)$ for the maximum of a finite real bilinear form over signs, $V(A)$ for its maximum over unit vectors and $K=\sup_{A\ne0}V(A)/S(A)$. Consider sequences with
$$
 V(A)=1,\qquad S(A)\to 1/K,\qquad
 t_{ij}=\langle u_i,v_j\rangle,\qquad \sum_{ij}a_{ij}t_{ij}\to1
$$
for real unit vectors. Use row sets $I$ and matrices $B$ on those rows with $S(B-A_{I,*})\to0$. Take orthogonal projections $P_i$ of rank at most a fixed $d$ with $P_i u_i=u_i$ and set $q_{ij}=\|P_i v_j\|^2$.

**Theorem 1.** Suppose at each fixed scale $\rho=2^{-l}$, $l\ge1$, eventually the family $(P_i)_{i\in I}$ can be covered by $N_l$ operator-norm balls of radius $\rho$, where
$$
                              N_l=o(2^{3l}) .
$$
The eventual starting index may depend on the scale. Then for every odd positive $m$, in the Hilbert tensor norm,
$$
 \sum_{i\in I}\left\|\sum_j b_{ij}
  \big((P_i v_j)^{\otimes m}-t_{ij}^m u_i^{\otimes m}\big)\right\|\to0.     \tag{1}
$$
For each $\alpha>0$ there exist a real polynomial $P$ and $\eta>0$, independent of $d$ and of all covering bounds, such that if $\liminf\sum_{i\in I,j}a_{ij}t_{ij}\ge\alpha$, then
$$
             \liminf\sum_{i\in I,j} b_{ij} t_{ij}(1-q_{ij})P(t_{ij}^2)
                         \ \ge\ \eta .                                   \tag{2}
$$

Both conclusions hold under this alternative assumption. At each scale partition the rows in $I$ into blocks $J$ of projection diameter at most $2\rho$, refining the partition at the previous scale, with
$$
              W_l=\limsup\sum_J V(B_{J,*})=o(2^{3l/2}) .                 \tag{3}
$$
Require such partitions through depths tending to infinity. Alternatively one can impose (3) on $A$ itself. Thus even arbitrarily many distinct projections are permitted, for example when constant-projection blocks have bounded sum of vector maxima. All assertions apply also with rows and columns interchanged.

Compare [the polynomial bound with a small correction](../ShortestListsAndSmoothPoints/AnalyticStrong42.md). Here no correction, angular discrepancy bound or absolute mass bound occurs. The restriction is on the family of projections. We give a consequence even for the directions of the optimal vectors themselves in §5. We use the Gaussian and Fourier inputs of [Singh](https://hexagonmath.org/2612.12164v1) in the forms in [the signed trace proof](../CurveTestsAndOptimalLists/Groth40.md) and [the rigidity proof](../ExactRankAndFieldTests/Analytic39.md).

## 1. Block budgets and response limits

For any matrix $M$ with $V(M)>0$ use the row weights $p_i$ of an actual unit-vector optimum, normalized to sum to one. By the second variation in [the local dimension argument, §1](../ArithmeticRankAndLocalDimension/Groth38.md), for Hilbert vectors of norm at most one,
$$
       \sum_i p_i^{-1}\left\|\sum_j m_{ij}h_j\right\|^2\le V(M)^2.        \tag{4}
$$
Zero-weight rows vanish and are omitted. In particular on a partition into $N$ blocks the sum of the restricted maxima is at most $\sqrt N V(M)$, by Cauchy–Schwarz on each block with its own column vectors and then across blocks. Also $V(B)\le1+o(1)$.

Hence the covering hypothesis implies (3). Choose covers down to a depth tending slowly to infinity. Attach each center meeting the family (meaning its ball meets it) to a preceding center by using one member of the family in its ball. Assign each row to a finest center and use the ancestor partitions. Summing the distances between successive centers gives diameter at most $8\rho$ at level $l$, so shift the levels by three. If (3) is imposed on $A$ use $A_{I,*}$ instead of $B$ throughout, since replacing one by the other costs $o(1)$ in both conclusions by testing tensor powers, using fixed $d$ for the trace in (2).

Take arbitrary subsets of $I$ and identify their projected spaces isometrically inside one $\mathbb R^{D}$, $D=\max(2,d)$, sending $u_i$ to $e=e_1$. Write $w_{ij}$ for the image of $P_iv_j$. On a subsequence take limits for odd $m$,
$$
 C_m=\lim\sum b_{ij}w_{ij}^{\otimes m},\qquad
 \tau_m=\lim\sum a_{ij}t_{ij}^m,
$$
where the first sums are over the selected rows and the second over the entire matrix. The norm bounds are one by the vector maximum. We show that **all** $C_m$ are multiples of $e^{\otimes m}$, with no averaging of the frame identifications.

Recall the Gaussian construction of [the signed trace proof, §§2–3](../CurveTestsAndOptimalLists/Groth40.md). For scalar coordinates of grades $a_s\ge1$ take independent standard Gaussian tensor rows $Y_s$ of orders $a_s$ on the common frame, and put $X_s=\langle Y_s,e^{\otimes a_s}\rangle$. A realizing odd pair of signs $f,g$ from Singh's Lemma 1 has a response $R=Ug$ which is the strong Gaussian $L^2$ limit of
$$
 R_n(Y)=\sum b_{ij}\mathbb E_Z g\left(
  \big(\langle Y_s,w_{ij}^{\otimes a_s}\rangle
                    +\sqrt{1-q_{ij}^{a_s}}Z_s\big)_s\right) .           \tag{5}
$$
Here $Z_s$ are fresh independent standard normals. In the normalized Hermite isometry each monomial of grade $m$ picks up tensor $C_m$ with the slots grouped into the appropriate rows. This proves convergence by orthogonality and finite truncation. For almost every pair
$$
 R=f(X)|R|,\qquad
 \mathbb E(|R|-f_t(X)R)\le D_t,\qquad
 \sum_{l\ge1}2^{3l/4}D_{1-2^{-l}}<\infty ,                            \tag{6}
$$
where $f_t$ averages at correlations $t^{a_s}$ and $D_t=1/K-\sum_m c_m t^m\tau_m$ for the grade correlations $c_m$. The gain argument there uses only row sign optimization, conditioning, and $S(B-A_{I,*})=o(1)$, and needs neither a trace identity nor averaging. This works also upon interchanging $f,g$.

## 2. Dilation by comparing Gaussian laws

For a finite selection of tensor rows, let $D_\sigma$ dilate those whole rows by a common $\sigma\ge1$. We claim
$$
                         \|R(D_\sigma Y)\|_2=o(\sigma^{3/2}).             \tag{7}
$$
The constants may depend on the selection and the frame dimension.

We detail a finite-dimensional comparison. In the **original** ambient tensor spaces consider the subspace $U_i$ which, on the selected rows, is the direct sum of tensor powers of $\operatorname{im} P_i$ of orders $a_s$. Its dimension is bounded by a fixed $M$. Within a block of diameter $2\rho$ the projections on $U_i$ differ in operator norm by at most $2\rho\max_s a_s$ by telescoping. Choose $\rho$ dyadic comparable to $1/\sigma$ and sufficiently small that this is at most $c/\sigma$ for a small absolute $c$.

Fix a reference $U_0$ from the block. Let $\Gamma$ be the Gaussian law obtained by dilating $U_0$ by $2\sigma$, leaving the rest standard. For any bounded function $F$ of the ambient Gaussian variables, the squared norm of its standard conditional expectation on $U_i$, evaluated with $U_i$ dilated by $\sigma$, is at most
$$
                              C_M\int |F|^2\,d\Gamma .                    \tag{8}
$$
One may condition additionally on arbitrary projected entries of unselected rows. Indeed freeze all unselected variables first, then apply Jensen.

To prove (8) use principal angle coordinates on $U_i,U_0$. Their ranks agree by closeness. In a principal plane the coordinate $x$ on $U_i$ under $\Gamma$ has variance $v=4\sigma^2\cos^2\theta+\sin^2\theta\ge3\sigma^2$. Its orthogonal partner conditional on $x$ has variance $4\sigma^2/v\in[1,4/3]$ and mean of modulus at most $2c|x|/\sigma$, since $|\sin\theta|\le c/\sigma$. For coincident directions just use the marginal. Other directions are unchanged. By Cauchy–Schwarz the square of standard conditional averaging is bounded by the conditional $\Gamma$ average of $|F|^2$ times the integral of the squared standard density divided by the conditional density. In one dimension for variance $w\ge1$ and mean $\mu$ the last integral is at most $\sqrt w\exp(\mu^2)$ by replacing the positive quadratic in the exponent by its value at $w=1$. Multiplying over planes costs at most $C_M\exp(4c^2\|x\|^2/\sigma^2)$. This is absorbed by the ratio of the desired marginal density to the $\Gamma$ marginal, bounded by $2^M\exp(-\|x\|^2/(3\sigma^2))$. This proves (8).

For the block take $F_i$ to be the sum with coefficients $b_{ij}$ of the column signs $g$ evaluated at the full ambient Gaussian readings of $v_j^{\otimes a_s}$. The conditional expectation in (8), retaining the projected entries on every row, is precisely the contribution of row $i$ in (5) upon frame identification. Since the selected tensor rows are scaled in full, the resulting norms do not depend on the identifications. Apply (8) with inverse weights from (4) for the block matrix, summing in $i$. The right hand side is at most $C_M V(B_{J,*})^2$ by (4) **pointwise**, since the same column signs and the same $\Gamma$ work throughout the block. Weighted Cauchy–Schwarz now bounds the block response norm by $\sqrt{C_M}V(B_{J,*})$, even if some rows are omitted. Add over blocks. At fixed $\sigma$ take the limit using Fatou and absolute continuity in the finitely many scaled variables. Condition (3) proves (7).

## 3. Sparsity from blockwise interpolation

Call a tensor axial if it is a multiple of the pure power of $e$. Suppose a nonaxial $C_m$ exists. Choose a degree-$m$ monomial $F$ with a perpendicular factor and limiting sum $A_0=\lim\sum b_{ij}F(w_{ij})\ne0$. Necessarily $m\ge3$ for the argument below. For clarity, if $m=1$ is nonaxial this is already impossible: near optimality gives
$$
 \sum_i\left\|\sum_j a_{ij}v_j-\left(\sum_j a_{ij}t_{ij}\right)u_i\right\|
 \le \left(2\sum_i\Big(\big\|\sum_j a_{ij}v_j\big\|-\sum_j a_{ij}t_{ij}\Big)\right)^{1/2}=o(1)
$$
by Cauchy–Schwarz and $V(A)=1$. Replacing $A$ costs $o(1)$ by the vector bound.

We interpolate the limiting sums with extra factor $q_{ij}^z$ for $\Re z>0$ without assuming that the original sums converge at nonintegral $z$. Extend the frame isometry by zero outside $\operatorname{im}P_i$, writing $E_i$ for the resulting contraction. Set
$$
        H_i(w)=F(E_i w)\|w\|^{2z}
$$
with zero value at zero. For each block use a representative projection $Q$ and replace $H_i(P_i v_j)$ by
$$
        H_i(Q v_j)+dH_i(Q v_j)[(P_i-Q)v_j].                          \tag{9}
$$
At $z=0$ use the ordinary polynomial. These functions and derivatives through order two are bounded on the unit ball by $C_m(1+|z|)^2$ for $\Re z\ge0$ since $m\ge3$.

We give the needed signed estimates explicitly. A matrix of values $\langle \xi_i,\zeta_j\rangle$ with bounded row and column norms pairs against the block with modulus at most a constant times the product of the norm bounds times $V(B_{J,*})$, allowing complex values by splitting into real and imaginary parts. Products of such representations use tensor products. For $w=Q'v_j$ with $Q'$ a convex combination of two representative projections, the values
$$
 H_i(w),\quad dH_i(w)[R_i v_j],\quad
 d^2H_i(w)[R_i v_j,T_i v_j]
$$
have such bounds respectively $C_{m,d}(1+|z|)^2$ times $1,\sup_i\|R_i\|,\sup_i\|R_i\|\sup_i\|T_i\|$ for row maps of rank at most $2d$. Indeed write $w=r\theta$ with $\theta$ a column unit vector when nonzero. In a derivative of order $b$ factor out the column scalar $r^{m+2z-b}$. The remaining products are contractions of the rows of $E_i$ with $\theta$ or derivative vectors, and inner products of derivative vectors with $\theta$ or one another, with coefficients of size $O_m((1+|z|)^2)$.
For example $\langle R_i v_j,\theta\rangle$ uses the Hilbert–Schmidt row $R_i$ against $\theta\otimes v_j$, and the two-vector term uses $R_i^*T_i$ against $v_j^{\otimes2}$. The rank bounds control the Hilbert–Schmidt norms. At zero all the readings vanish.

Compare (9) on a child block with its value at the parent representative by moving $Q$ linearly between the two. Differentiation cancels the first derivatives, leaving
$$
        d^2H_i(Qv_j)[\dot Qv_j,(P_i-Q)v_j].
$$
Here the maps have norms $O(2^{-l})$ for child level $l$ and ranks at most $3d$, harmless by the same estimate. Thus the total signed difference has limsup bounded by $C_{m,d}(1+|z|)^2 2^{-2l} W_l$. The estimates are summable.

At each fixed level take a common subsequence with locally uniform limits of the signed approximations on the open half-plane. This uses (9), the level norm bound and normal families. The limits extend continuously to zero with convergence there: the radial factors $r^{m+2z-b}$ in (9) have uniformly bounded $z$ derivatives on bounded subsets of the closed half-plane by the positive exponent margin, so the same block estimate gives equicontinuity there. Taking the level limit yields a holomorphic function of at most quadratic growth, continuous at zero. For every nonnegative integer $z$ this is the original limiting moment with factor $q_{ij}^z$. Indeed for such $z$ the Taylor remainder in (9) is a polynomial with at least two factors of $(P_i-Q)v_j$, giving cost $O_{m,d,z}(2^{-2l})V(B_{J,*})$ by the same Hilbert tensor contractions, now allowing row-dependent projections inside polynomial factors. In particular the value at zero is $A_0$.

At every positive integer $z$ with $C_{m+2z}$ axial the value vanishes by the perpendicular factor. Dividing by $(1+z)^2$ and using the half-plane Blaschke condition gives
$$
           \sum_{\{j\ \mathrm{odd}: C_j\ \mathrm{axial}\}}1/j<\infty.   \tag{10}
$$

## 4. Axiality and signed separation

Here is the precise application of [the Fourier proof, §4](../CurveTestsAndOptimalLists/Groth40.md) with estimates (7) and (10). The possible growth in (7) matters in excluding polynomial solutions of the frequency equations.

* Simultaneous dilation of a prefix gives polynomially weighted square integrability on almost every tail by Gaussian density lower bounds on balls and dyadic summation, since (7) grows at most polynomially. For dilation of a **single** tensor row, polynomial dependence on its perpendicular entries still implies independence for $R$ and $R_\pm$. A nonconstant polynomial on a positive measure of sections has degree at least two there by the sign constraint (6), since a nonconstant affine function takes both signs. The scalar density under dilation loses at most a factor $\sigma$ relative to the original, while the perpendicular mean square grows at least as $\sigma^4$ on those sections. Fatou contradicts the little-oh square bound $o(\sigma^3)$ from (7). The same holds after any fixed orthogonal mixing among rows of equal grade, by applying the estimates to the transformed signs.
* On every prefix the Fourier transform of $R$ satisfies the incidence equations of that proof by (5), first testing locally under strong convergence. The equations jointly at most linear in scalar frequencies pass to $R_\pm$ by (6) and the Gaussian product-rule estimate there. On a chart with nonzero perpendicular frequency in a higher-grade row these equations determine all scalar frequencies as functions of the perpendicular frequencies. The sign relation forces vanishing on the chart whenever both signs occur in the scalar section. This eventually holds on increasing prefixes by reverse martingale convergence. Hence those perpendicular rows are absent by the polynomial exclusion above.

* Whenever a perpendicular row is absent, every Hermite coefficient of $g$ involving the corresponding scalar coordinate must have axial grade by tensor symmetry. Thus $g$ ignores that coordinate by (10) and [the sparse Hermite lemma, §2](../ExactRankAndFieldTests/Analytic39.md), applied to the difference from its conditional mean. Interchanging signs gives the same conclusion for $f$. Only grade-one variables remain.
* Choose the sign pair satisfying (6) in both directions with $\operatorname{Im}\sum c_m i^m>2\log(1+\sqrt2)/\pi$ as in the cited Fourier proof. In grade one the rank-one minors and the disjointness of the two signs for fixed scalar variables allow Singh's Lemma 3, since we have precisely the weighted square integrability used there. The common-line and tail argument of that proof now confines $g$ to at most one grade-one direction. Specifically, absence of perpendicular frequencies in a row direction gives polynomial dependence and hence independence by the first step. Some initial finite row set has genuine perpendicular dependence for both signs on positive measures of tails by the sparse lemma and oddness. The corresponding common spectral lines therefore project nontrivially to it eventually. The lines agree under projection by restriction to shorter sections, so their limiting finite projections are deterministic by tail triviality. Applying the first and third steps in the orthogonal directions proves the assertion. Conditioning $f$ on the one direction contradicts the one-variable bound used in that proof.

Thus every $C_m$ is axial. Since the subset of selected rows was arbitrary, selecting by the sign of each transverse coordinate in the common frame shows that the sum over rows of its absolute value tends to zero. There are only finitely many coordinates for a fixed $m$, proving (1). Tracing the tensors for $m+2$ and contracting with $u_i^{\otimes m}$ gives
$$
           \sum b_{ij}t_{ij}^m(q_{ij}-t_{ij}^2)\to0 .
$$
The scalar differences $\sum b_{ij}t_{ij}^m(1-t_{ij}^2)$ admit one common polynomial separating them from zero in the sense of [§1 of the polynomial bound](../ShortestListsAndSmoothPoints/AnalyticStrong42.md). Hence (2) follows.

## 5. A spectral consequence for the optimizing vectors

Now take **exact** maximizing vectors and their probability weights $p_i,r_j$ from (4) and its transpose. Their two covariance operators agree:
$$
        M=\sum_i p_i u_i u_i^*=\sum_j r_j v_j v_j^*
                      =\sum_{ij}a_{ij}u_i v_j^* ,
$$
by the vector optimality equations.

**Theorem 2.** Suppose some row sets of weight with liminf at least $\alpha>0$ have unit vectors which eventually at each fixed dyadic scale $\rho$ are coverable in Euclidean norm by $N(\rho)=o(\rho^{-3})$ balls as $\rho\downarrow0$. There is $\beta(\alpha)>0$ independent of all covering bounds such that for **every** fixed $D$,
$$
                  \liminf \sum_{j>D}\lambda_j(M)\ \ge\ \beta(\alpha)
$$
with decreasing eigenvalues. This also holds for column sets.

For example, if the spectra are tight, asymptotically zero weight can lie even at vanishing distance from uniformly Lipschitz images of a bounded square, allowing the images to vary with the matrix. Tightness here means the limsup spectral tail tends to zero as $D\to\infty$. The example follows by covering the square at each scale and applying the theorem on any positive-weight subsequence. In particular, for optimizing directions placed isometrically in a common separable Hilbert space, a weak probability limit in the **norm topology** of the weighted row laws gives zero mass to every such Lipschitz surface. Indeed weak convergence to a probability law implies tight spectra by approximating a compact set of high mass by a finite-dimensional subspace, or by testing the bounded squared distance to increasing finite-dimensional subspaces on the unit sphere. Positive mass on a compact surface would give positive mass in shrinking neighborhoods along a subsequence by the open-set inequality.

**Proof.** Fix $D\ge1$ and let $Q$ project onto the first $D$ eigenvectors, padding with zero eigenvalues in a larger ambient space as needed. Write $\gamma=\operatorname{Tr}((1-Q)M)$. Discard from the selected rows those with $\|(1-Q)u_i\|>1/2$, losing weight at most $4\gamma$.
For the remaining rows put $z_i=Qu_i/\|Qu_i\|$ and
$$
                 P_i=Q-z_i z_i^*+u_i u_i^* .
$$
These projections fix $u_i$ and are uniformly Lipschitz functions of it on the retained set. Thus their covering numbers obey Theorem 1, and $\|P_i-Q\|_{\mathrm{HS}}^2=2\|(1-Q)u_i\|^2$.

By (4) and Cauchy–Schwarz the absolute pairing with $a_{ij}$ of two families of Hilbert vectors is bounded by the product of their weighted root mean square norms with weights $p_i,r_j$, using the column-weighted version of (4) from the same second variation. For each positive odd $m$ we obtain on the retained set
$$
   \left|\sum a_{ij} t_{ij}^m (1-q_{ij})\right|
                      \le \sqrt\gamma+\sqrt{2\gamma}.
$$
Indeed for the term $1-\|Qv_j\|^2$ multiply the column tensor $v_j^{\otimes m}$ by this scalar. For the remaining difference use the row tensors $u_i^{\otimes m}\otimes(Q-P_i)$ against $v_j^{\otimes(m+2)}$, pairing the last two slots in Hilbert–Schmidt norm.

Take any subsequence on which $\gamma$ tends to the liminf. If this limit is less than $\alpha/8$ then the retained score has liminf at least $\alpha/2$ since each row scores $p_i$. Apply (2) with $B$ the original restricted matrix and this latter threshold. Writing $\|P\|_1$ for the sum of absolute coefficients, the liminf is at least
$$
                 \left(\frac{\eta}{(1+\sqrt2)\|P\|_1}\right)^2 .
$$
The smaller of this positive number and $\alpha/8$ works, taking $P$ nonzero as one may in the scalar separation argument. This proves Theorem 2.

## 6. Extremizing operators

Here is a consequence with no sequence hypotheses and no requirement that the operator have an integrable kernel. Let $T: L^2(\nu)\to L^2(\mu)$ be a contraction between real probability spaces with
$$
                      \|T\|_{\infty\to1}=1/K .
$$
Suppose there are measurable unit-vector fields $u,v$ in a common separable Hilbert space with
$$
                        \int\langle u,Tv\rangle\,d\mu=1,
$$
where $T$ acts coordinatewise. Then the two image probability measures on the sphere give zero mass to every compact set with covering numbers $o(\rho^{-3})$. In particular both measures give zero mass to all countable unions of Lipschitz surfaces. The assumptions force $Tv=u$ and $T^*u=v$ by equality in Cauchy–Schwarz.

Indeed approximate both fields in mean square by finite-valued unit-vector fields $u_n,v_n$. Compress the bilinear form to the finite partitions of these simple functions, giving the matrix with entries $\langle 1_i,T1_j\rangle$. Each sign maximum is at most $1/K$ and the vector maximum is at most one by contraction. The given scores tend to one, so normalization by the vector maxima gives the hypotheses of Theorem 1. The scores restricted to any row sets agree up to $o(1)$ with their $\mu$ masses, uniformly by $\|Tv_n-u_n\|_2\to0$.

If the image of $u$ gives mass $\alpha>0$ to such a compact set, select all rows whose values lie within a shrinking distance of the compact set, slowly enough to retain liminf mass at least $\alpha$. These rows obey the covering hypothesis on the vectors by passing to half the radius for each fixed scale. Choose a finite-rank $Q$ with both mean squared residuals of $u,v$ below $\epsilon$, possible by separability. For $u_n,v_n$ the same holds eventually. Repeat the proof of Theorem 2, using actual partition probabilities as weights. The weighted pairing inequality holds directly by contraction, with normalization factor $1+o(1)$. Thus for every sufficiently small $\epsilon$ the polynomial gap at score threshold $\alpha/2$ is bounded above by $(1+\sqrt2)\|P\|_1\sqrt\epsilon$. This contradicts independence from the projection rank and covering bounds. Apply the same reasoning to the adjoint.
