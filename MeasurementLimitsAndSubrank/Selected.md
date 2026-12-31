# Limiting visibility of universal parents that see only selected outcomes

A rank-one measurement on $\mathbb C^d$ is a finite list $w_a P_a$ of weighted ray projections with positive weights and sum $I$. We use generalized visibility. A joint POVM at visibility $\eta$ must have marginal effects dominating $\eta w_aP_a$ in positive semidefinite order. Write $H^g_k(d)$ for the infimum of the best visibility over families of $k$ POVMs with arbitrary finite outcome counts. Rank-one refinements suffice, since summing a parent over the refined labels gives a parent for the original family.

Consider the universal prescription

$$
 G_{a_1,\ldots,a_k}=
 \left(\prod_{j=1}^k w_{j,a_j}\right)
 K(P_{1,a_1},\ldots,P_{k,a_k}).
 \tag{1}
$$

The same function $K$ must work for all choices of the measurements. Its values must be positive semidefinite, the joint effects must sum to $I$, and every marginal must dominate the requested multiple of the input effect. The kernel may depend on $k,d$ and the order of the slots. It cannot consult the unselected rays. Write $S_k(d)$ for the supremal universal visibility in (1). No regularity, covariance or degree bound is required.

## 1. The gap

**Theorem.** Put $p=2/(d+1)$ for $d\ge2$. For $k\ge2$ and $0<r<1/2$, write $b=2d\log(1+2/r)$. Then

$$
 p\le S_k(d)
 \le\frac{p+\sqrt{2p b/k}+b/(3k)}{1-2r}.
 \tag{2}
$$

On the other hand, with $X$ of density $(d-1)(1-x)^{d-2}$ on $[0,1]$,

$$
 H^g_k(d)\ge p+\Delta_d,\qquad
 \Delta_d=\mathbb E[X(1-dX)\mathbf 1_{X<1/d}]>0.
 \tag{3}
$$

Consequently $S_k(d)$ tends to $2/(d+1)$ at fixed $d$, strictly below the unrestricted limit. The latter exists by appending settings. Taking $r=1/(2k)$ gives error $O(\sqrt{\log k/k}+d\log k/k)$ with absolute constants. In particular for $k\ge d^3$ and growing $d$, $d S_k(d)=2+o(1)$ whereas $d H^g_k(d)=\log d+\gamma+o(1)$ by [the harmonic asymptote](../VisibilityAndSubrank/Harmonic.md), Theorem 1 and Section 7. Here $\gamma$ is Euler's constant. The ratio of true visibility to the best guarantee of (1) is unbounded.

**Scope for sum-of-squares bounds.** This gives a negative answer to asymptotic tightness in polynomial degree for the fixed-dimension rank-one prescription in [D, Section VI.B, the passage from (49) to dimension-dependent bounds]. At every fixed $d$, for each sufficiently large but fixed $k$, **all** degrees taken together stay below the true value. The upper bound only needs universal validity of (1), so adding determinant identities, more words or more flexible positivity certificates cannot remove the loss within this prescription. The kernel attaining the lower bound in (2) need not belong to a particular restricted polynomial basis. This conclusion does not concern the dimension-free fixed-outcome optimization $\chi^g_k(n)$ in (49), or parent rules using extra sampled or summed labels from the same measurement.

A second version holds if (1) is tested **only on orthonormal bases** and $d\ge3$. The same bounds (2) hold for that prescription, although the true universal guarantee on bases alone is at least $(\sum_{i=1}^d1/i)/d$. In particular, in dimension three even restricting the inputs to bases already exhibits a strict gap for large $k$.

## 2. Completing a tilted measurement

Let $\sigma$ denote uniform probability on the ray projections. For a fixed ray $Q$ write $x(P)=\operatorname{tr}(QP)$. We have

$$
 \int P\,d\sigma(P)=I/d,\qquad
 \int x(P)P\,d\sigma(P)=\frac{I+Q}{d(d+1)} .
 \tag{4}
$$

Indeed $x$ has the law of $X$ in (3) by normalizing independent mean-one exponentials. The second formula follows from invariance about $Q$ and the first two scalar moments $1/d$ and $2/(d(d+1))$. By the convex hull theorem applied to the first and second matrix moments, there is a finite probability measure $\mu$ on rays satisfying (4) for all $Q$ simultaneously. Use weights $d\mu(P)$ to form a fixed test measurement.

Use this measurement in each slot. Its parent $G$ defines a probability law $\nu$ on tuples of selected rays by taking the normalized trace. Denote the coordinates by $P_j$, set $\bar P=k^{-1}\sum_jP_j$, and let $\lambda$ be its largest eigenvalue. Then

$$
 \eta\le\mathbb E_\nu\lambda.
 \tag{5}
$$

In fact the expectation of the score $\operatorname{tr}(\bar P G)/\operatorname{tr}G$ under this law is at least $\eta$ by the marginal inequalities and the sum of the weights $d$ in each slot. Each score is bounded by $\lambda$, and zero effects may be ignored.

For any fixed $Q$ and any $z\ge0$, change the weights of the test measurement by the factors $(1+z x(P))/(1+zp)$. The new sum is

$$
 \frac{I+z(I+Q)/(d+1)}{1+zp}\le I.
$$

Complete it to a measurement by adding a spectral decomposition of the positive remainder, retaining the old labels even when rays coincide. Repeat in all slots. The parent effects on tuples of old labels are the old effects multiplied by the product of the factors, **exactly** by (1). All added effects are positive. Hence

$$
 \sum_{\rm old\ tuples} G_{a_1,\ldots,a_k}\prod_j(1+z x(P_j))
 \ \le\ (1+zp)^k I .
 \tag{6}
$$

The same proof allows different rays $Q_j$ and parameters $z_j$ in every slot, with the corresponding product on the right. This uses positivity and normalization alone. In particular taking traces gives a scalar product-moment bound even though the selected rays under $\nu$ can be heavily dependent.

## 3. Concentration with no independence assumption

For $s>0$ use $e^{s x}\le 1+(e^s-1)x$ on $[0,1]$. Equation (6) gives

$$
 \mathbb E_\nu e^{sk(\operatorname{tr}(Q\bar P)-p)}
 \le e^{kp(e^s-1-s)} .
$$

Take a Euclidean $r$-net of the unit sphere of cardinality at most $e^b$ by ball packing. A maximizing vector and its nearest net point have quadratic forms differing by at most $2r\lambda$. Therefore by Jensen and the sum bound on the exponential of a maximum,

$$
 (1-2r)\mathbb E_\nu \lambda\le
 p+\frac{b}{sk}+\frac{p(e^s-1-s)}{s}.
$$

For $0<s<3$, the power series gives $e^s-1-s\le s^2/(2(1-s/3))$. Taking $a=\sqrt{2b/(kp)}$ and $s=a/(1+a/3)$ proves the upper bound in (2).

## 4. Two responses to the same Haar parent

First use the parent $dU\,d\sigma(U)$, with independent conditional responses for the settings. At a setting $w_aP_a$ take probabilities $w_a x_a$ with $x_a=\operatorname{tr}(P_a U)$. This is exactly (1), with

$$
 K(P_1,\ldots,P_k)=d\int U\prod_j \operatorname{tr}(P_jU)\,d\sigma(U).
$$

The marginals are $w_a(I+P_a)/(d+1)$ by (4), proving the lower bound in (2).

For the unrestricted case use the threshold response from isotropic-state models [B],

$$
 w_a x_a\mathbf 1_{x_a\ge1/d}
 +\frac{w_a}{d}\left(1-\sum_b w_b x_b\mathbf 1_{x_b\ge1/d}\right).
$$

This is a probability law since $\sum_b w_b x_b=1$. The first contribution to the marginal commutes with $P_a$ by invariance. The second is scalar, since the integral of $U x_b\mathbf 1_{x_b\ge1/d}$ is a fixed linear combination of $I$ and $P_b$ and $\sum_b w_bP_b=I$. Thus the eigenvalue on the ray, divided by $w_a$, is

$$
 d\mathbb E[X^2\mathbf 1_{X\ge1/d}]
 +\frac1d-\mathbb E[X\mathbf 1_{X\ge1/d}]
 =p+\Delta_d .
$$

Positivity on the complement proves (3). The improvement uses the entire setting through the unused mass.

For bases one can instead output the largest coordinate in each basis. Phase invariance gives diagonal marginals and permutation symmetry gives the eigenvalue on the required ray as the mean largest squared coordinate. It is $(\sum_{i=1}^d1/i)/d$ by the independent exponential representation and independence of their sum from the normalized coordinates. This exceeds $p$ for $d\ge2$, by induction on $d$.

## 5. Bases alone

Assume $d\ge3$ and (1) only for bases, first with measurable $K$. The kernel is bounded by $I$ since any tuple of rays occurs in some tuple of bases. Sample $k$ independent Haar bases and use the normalized traces of the parent effects to select a tuple of rays. Its law $\nu$ satisfies (5) as before. Relative to $\sigma^k$ its density is $d^{k-1}\operatorname{tr}K(P_1,\ldots,P_k)$, by summing over labels and Haar invariance. Given those selected rays the other rays in each basis thus complete them by independent Haar bases of their orthogonal complements. One may equivalently start with independent Haar bases with one uniformly marked ray each and reweight by that density, which depends only on the marked rays. The marginal law of the full unmarked bases is unchanged by normalization.

Fix $Q$ and its overlap function $x$. For a real polynomial $f$ define
$$
 Tf(x)= f(x)+(d-1)\mathbb E f((1-x)Z)
$$
where $Z$ has density $(d-2)(1-z)^{d-3}$ on $[0,1]$. This is the conditional mean of the basis sum of $f$ of the overlaps, given a uniformly marked ray of overlap $x$ in a Haar basis. Thus for distinct slots and any polynomials with $\mathbb E f_j(X)=0$,

$$
 \mathbb E_\nu\prod_{j\in J} (Tf_j)(x(P_j))=0
 \qquad(\varnothing\ne J\subseteq\{1,\ldots,k\}).
 \tag{7}
$$

Indeed the conditional product is the conditional expectation of the product of basis sums, whose unmarked expectation is zero by independence.

On polynomials of degree at most $m$, the operator $T$ is self-adjoint for the law of $X$: its bilinear form is $1/d$ times the expected product of the two basis sums. Its diagonal in the monomial basis is $1+(d-1)(-1)^j\mathbb E Z^j$ in degree $j$. Only the degree-one entry vanishes, since $\mathbb E Z=1/(d-1)$ and $\mathbb E Z^j<\mathbb E Z$ for $j>1$. Also $T1=d$ and $T(x-1/d)=0$. Therefore every polynomial orthogonal to $1,x$ is $Tf$ for a centered polynomial $f$.

For $m\ge2$ subtract the affine projection of $(1-x)^m$ to obtain
$$
 R_m(x)=(1-x)^m-A_m+B_m x,\qquad
 \frac{A_m}{B_m}=\frac{2m+d-1}{m(d+1)},\qquad
 B_m=\frac{d(d+1)m}{(d+m-1)(d+m)} .
$$
These coefficients follow from $\mathbb E(1-X)^m=(d-1)/(d+m-1)$ and $\mathbb E[X(1-X)^m]=\mathbb E(1-X)^m/(d+m)$. In particular $R_m$ is orthogonal to $1,x$. The pointwise inequality
$$
 1+zx\le1+z A_m/B_m+(z/B_m)R_m(x)
$$
has nonnegative sides for $z\ge0$. Multiply over slots and take expectations. Every nonconstant product of residuals vanishes by (7), so
$$
 \mathbb E_\nu\prod_j(1+z x(P_j))\le(1+zA_m/B_m)^k.
$$
Sending $m$ to infinity recovers the scalar version of (6), proving (2) for bases. The restriction $d\ge3$ here matters, since for qubit bases there are further odd-degree null directions.

## 6. Removing measurability

The basis-only version holds even without measurability of $K$. Here is an alternative proof using Gleason's theorem [G]. In fact, for $d\ge3$, positivity and normalization on every tuple of bases imply normalization on **every** tuple of rank-one POVMs in (1).

To see this, extend normalization one slot at a time. Fix weighted POVMs in the already extended slots, bases in the slots yet to be extended, and sum (1) over these fixed measurements, leaving a function $A(P)$ of the current selected ray, without its weight. The induction hypothesis gives $\sum_{P\in\mathcal B}A(P)=I$ for every basis $\mathcal B$ of projections. For each vector $z$ the nonnegative frame function $z^*A(P)z$ therefore equals $\operatorname{tr}(D_z P)$ by [G], with $\operatorname{tr}D_z=\|z\|^2$. Summing with any rank-one POVM weights gives $\|z\|^2$ again. This proves the induction.

The marginal inequalities need only be used for the score in (5). Choose the finite measure $\mu$ of Section 2 specifically as a convex combination of uniform laws on bases. Such a combination exists by applying the convex hull theorem to the first and second moments of a uniform ray from a Haar basis. Keep the basis label on every ray. Generate each setting by first picking the basis with its specified probability. Averaging the scores over these independent choices gives (5) by the marginal inequalities on bases, because (1) multiplies each joint effect by the product of the basis probabilities. The proof of (6) now uses the extended normalization and gives the same conclusion. No extension of the marginal inequalities to arbitrary input POVMs is asserted.

## 7. The rank and the field can both vary

There is an exact extension to **every** rank $1\le l<d$ over $\mathbb C$ or $\mathbb R$. Put $\beta=1$ or $1/2$, respectively. Use measurements with effects $w_aP_a$, where now all $P_a$ have rank $l$, and require (1) for all such weighted measurements. For depolarizing visibility require the precise marginal
$$
 w_a\left(\eta P_a+(1-\eta)(l/d)I\right).
$$
As $k\to\infty$ at fixed $l,d$, the two suprema for (1) tend respectively to
$$
 p_l=\frac{\beta l+1}{\beta d+1}
 \quad\text{(generalized)},\qquad
 \frac{1}{\beta d+1}
 \quad\text{(depolarizing)} .
$$
Both limits are strictly below the true worst-case guarantees in the corresponding models. In particular the depolarizing limit of the restricted prescription is independent of the rank. No divisibility of $d$ by $l$ is needed.

For the upper bound take the analogue of the cubature in Section 2 using Haar rank-$l$ projections with weights $(d/l)\mu(P)$. For a unit vector $u$ the overlap $x=u^*P u$ has beta law with parameters $\beta l,\beta(d-l)$ by the Gaussian representation. The eigenvalue along $u$ of $(d/l)\int xP\,d\mu$ is $\mathbb E X^2/\mathbb E X=p_l$, now writing $X$ for this overlap. On the orthogonal complement the eigenvalue is $(l-p_l)/(d-1)\le p_l$, by the trace and invariance. Thus tilting by $(1+zx)/(1+zp_l)$ leaves a positive remainder proportional to the projection onto $u^\perp$. This is a positive sum of rank-$l$ projections when nonzero, by taking all coordinate $l$-subsets of an orthonormal basis of $u^\perp$ with uniform weights and rescaling. Completion therefore works within the prescribed class. Equations (5) and (6) still hold, with $p_l$ for the tilt. In (5) the score is at least $\eta$ for generalized visibility and $\eta+(1-\eta)l/d$ for depolarizing visibility by tracing against each rank-$l$ projector. Section 3 applies unchanged. The upper estimate (2) holds with $p_l$ for either score.

For the matching lower bounds, the latent variable $U$ of Section 4 remains a ray even though the $P_a$ have rank $l$. Use the probabilities $w_a\operatorname{tr}(P_aU)$. The marginal divided by $w_a$ is scalar on each of the two subspaces. On $P_a$ its eigenvalue is $(d/l)\mathbb E X^2=p_l$, and the total trace is $l$. This realizes both displayed values. For the unrestricted improvement use
$$
 w_a x_a\mathbf 1_{x_a\ge l/d}
 +\frac{lw_a}{d}\left(1-\sum_b w_b x_b\mathbf 1_{x_b\ge l/d}\right)
$$
with $x_a=\operatorname{tr}(P_a U)$. As in Section 4 the second contribution is scalar, and the total marginal trace divided by $w_a$ is $l$. The eigenvalue on $P_a$ becomes
$$
 p_l+\mathbb E\big[X(1-(d/l)X)\mathbf 1_{X<l/d}\big]>p_l .
$$
This strictly improves both visibilities. These unrestricted lower bounds also cover every measurement with $l\|E_a\|\le\operatorname{tr} E_a$: a nonzero such effect rescaled to trace $l$ has spectrum in the unit cube with integral sum $l$, so it is a convex combination of rank-$l$ projections. Indeed a nonintegral point has at least two fractional coordinates admitting opposite perturbations and is not extreme. Refine first and then group outcomes. The prescribed depolarization is linear in each effect.

## 8. The exact dividing line for equal orthogonal blocks

Suppose the only allowed measurements are orthogonal decompositions into $m=d/l\ge2$ blocks of dimension $l$ over either field. Then the unrestricted limiting generalized visibility is
$$
 V=\mathbb E\max_{1\le i\le m} X_i,\qquad
 (X_1,\ldots,X_m)\sim\operatorname{Dirichlet}(\beta l,\ldots,\beta l).
$$
The limiting generalized visibility of (1) is
$$
 \begin{cases}
 V & m=2,\\
 p_l & m\ge3 .
 \end{cases}
$$
The gap in the second line is strict. The corresponding depolarizing limits are obtained by applying $v\mapsto(v-1/m)/(1-1/m)$ to all these values.

Indeed the Haar parent can choose the block with largest squared projection of its latent unit vector. By invariance and the Gaussian representation its marginal is scalar on each of the chosen block and its complement, with eigenvalue $V$ on the block and trace $l$. Conversely, by the score argument (5) any parent is bounded in score by
$$
 \max_{\|u\|=1}\frac1k\sum_{j=1}^k \max_i u^*P_{j,i}u .
$$
Finite equally weighted families of rotated decompositions approximate the Haar mean uniformly in $u$ by uniform continuity, partitioning the compact group and approximating the cell masses by rational weights. This gives the limiting upper bound, since the universal guarantees decrease under appending settings. We have $V>\mathbb E\sum X_i^2=p_l$ because the maximum exceeds the weighted mean almost surely. With two blocks each one determines the other, so the maximizing rule is of the form (1), using the threshold $1/2$ and splitting ties equally.

For $m\ge3$ we prove that exact normalization extends from these decompositions to all weighted rank-$l$ measurements. The score argument of Section 6 with a finite mixture of decompositions matching the first two Haar moments then applies verbatim, as does the completion in Section 7. This gives the stated restricted limit.

Here is the needed extension lemma in detail. Let $f$ be a nonnegative function of $l$-planes whose sum on every orthogonal decomposition is the same constant. It is bounded. We show that $f(P)=\operatorname{tr}(DP)$ with a Hermitian (real symmetric in the real case) matrix $D$, identifying subspaces with their projections. For $l=1$ this is [G]. Assume $l\ge2$. For rays $x,y$, the difference
$$
 f(A\oplus x)-f(A\oplus y)
$$
is independent of the $(l-1)$-plane $A$ perpendicular to both. First suppose $x\perp y$. For two choices $A,A'$ choose an $(l-1)$-plane $B$ perpendicular to their sum and to both rays, possible since $d\ge3l$. Swapping the rays between $A$ and $B$ leaves the sum of the two values unchanged by completing to the same decomposition. Hence the differences at $A$ and $A'$ both equal that at $B$. For arbitrary $x,y$ take a ray orthogonal to both and to $A,A'$, and subtract the two orthogonal comparisons.

The differences add around triples by choosing a common $A$. Thus they equal $g(x)-g(y)$ for a bounded function $g$ of rays. For any $l$-plane $P$, choose an auxiliary $l$-plane perpendicular to it and replace its orthonormal basis rays one by one by those of $P$. Telescoping shows that the sum of $g$ on the basis of $P$ depends only on $P$, and that its difference from $f(P)$ is the same on perpendicular $l$-planes. This difference is constant since any two have a common perpendicular $l$-plane. Add a constant to $g$ so the sums agree with $f$. Grouping every full orthonormal basis into blocks shows that $g$ is a bounded frame function. Apply [G] after a constant shift to ensure nonnegativity and then undo the shift. This proves the lemma. In particular summing $f$ with weights over any tight family gives the same constant $\operatorname{tr}D$ as on decompositions. Apply the lemma to each scalar quadratic form in the one-slot induction of Section 6.

## 9. Example and references

For qutrits the limit for the prescription is $1/2$, while the guarantee for arbitrary bases is at least $11/18$. For instance $k\ge100000$ and $r=1/40$ in (2) give an upper bound strictly below $11/18$ (use $6\log81<27$). The same comparison with $11/18$ extends to arbitrary qutrit POVMs if one invokes [R], since depolarizing visibility $5/12$ gives generalized visibility at least $5/12+(1-5/12)/3$ after rank-one refinement. Equations (2) and (3) and the strict separation for all sufficiently large $k$ in every dimension are independent of [R].

For sufficiently large $d$, [H] gives the exact isotropic steering threshold $(H_d-1)/(d-1)$ with $H_d=\sum_{i=1}^d1/i$. Thus its result implies $H_k^g(d)\ge H_d/d$ for all $k$ in that regime by rank-one refinement, and in the limit of many settings equality follows by the basis test in the harmonic asymptote. This strengthens the unrestricted side of the comparison. No conclusion here relies on [H] except this exact large-dimension statement.

* [G] A. M. Gleason, [Measures on the closed subspaces of a Hilbert space](https://doi.org/10.1512/iumj.1957.6.56050), Journal of Mathematics and Mechanics 6 (1957), 885–893.
* [H] X. Huang, [The exact steering threshold of isotropic states in sufficiently large dimension](https://doi.org/10.5281/zenodo.25527029), preprint.
* [D] S. Designolle, [Most incompatible measurements and sum-of-squares optimisation](https://arxiv.org/abs/2509.10381v4), Section VI.B and Conclusion.
* [B] J. Barrett, [Nonsequential positive-operator-valued measurements on entangled mixed states do not always violate a Bell inequality](https://arxiv.org/abs/quant-ph/0107045). For the isotropic form see M. L. Almeida et al., [Noise robustness of the nonlocality of entangled quantum states](https://arxiv.org/abs/quant-ph/0703018). The response and the estimate used here are given explicitly in Section 4.
* [R] J. Ruddiman, [Exact POVM steering bound for two-qutrit isotropic states](https://github.com/JacobRuddiman/qutrit-iso-steering/tree/4333415), preprint. Only the optional comparison in this section uses this input.
* Y. Sultan Abylkairov, [Four mutually unbiased qutrit bases are maximally incompatible under arbitrary noise](https://github.com/OpenRSI-Foundation/physics-commons/issues/11558), an example of a universal parent of the form (1) at four settings. No numerical certificate enters the proof above.
