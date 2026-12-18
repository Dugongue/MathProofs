# When do s+1 positive Gaussian components suffice? An answer for Peter Graham's real third-moment problem

## Headline

For real Gaussian mixtures with positive weights and positive-definite covariances matching a prescribed mean, positive-definite covariance C and centred third moment T, Peter Graham (Hexagon 2612.00466, "Gaussian mixture length at order three equals one plus slice rank for complex covariances", Theorem 3) proved that the minimum number of components is s+1 or s+2, where s is the real slice rank of T. He gave a single example of s+2: C = I, T = 12xyz. He also showed that three components always suffice in two variables, against di Dio's four, but did not say whether three are ever needed. **We decide which case occurs.** For every (C, T) the answer is s+1 exactly when T is scaled below a threshold λ\*(C, T) in (0, ∞]. For slice rank one, λ\* = ∞, meaning two components suffice at every scale, if and only if **the real zero set of T is a single hyperplane**; this condition does not involve C. The thresholds are exact: λ\* = 6 for (I, xyz) and λ\* = 3√3 for (I, xy²). So three components **are** necessary in two variables, and Graham's bivariate bound is sharp.

Graham would care because this replaces the one example in his Theorem 3 with a complete description in the slice-rank-one case, which covers every bivariate prescription. It also shows that the dichotomy depends on the size of T relative to C, not only on algebraic invariants.

## Results

| # | Statement | Source question | Status |
|---|---|---|---|
| 1 | Two-component normal form: (C,T) is realized by 2 components iff T = vQ and there are X,Y>0 with XC+Q−XY(2X+Y)v²/27 ≻ 0 and YC−Q−XY(X+2Y)v²/27 ≻ 0 | Graham 2612.00466, Thm 3 (which of s+1, s+2) | PROVED |
| 2 | Threshold theorem, every s: {λ>0 : (C,λT) needs only s+1 components} = (0, λ\*) with 0 < λ\* ≤ ∞ | same | PROVED |
| 3 | Slice rank one: λ\*(C,T) = ∞ iff the real zero set of T is a hyperplane (independent of C) | same | PROVED |
| 4 | Exact thresholds for T = x·q(y): λ\*_x = 3√3/√(m²+2pq′); λ\*(I,xyz) = 6; λ\*(I,xy²) = 3√3 | same, and Graham's example 12xyz | PROVED |
| 5 | In two variables three components are sometimes necessary (e.g. C=I, T=6xy²), so "three suffice" is sharp; in one variable two always suffice | Graham 2612.00466, §3 final paragraph | PROVED |

### Setting and notation

Work over ℝ in n ≥ 1 variables. S_d is the space of real forms of degree d. A quadratic form is identified with its symmetric matrix. P ≻ 0 means positive definite and P ⪰ 0 means positive semidefinite. A *prescription* is (μ, C, T) ∈ S_1 × S_2 × S_3 with C ≻ 0. A *k-component realization* consists of weights w_j > 0 with Σ w_j = 1, component means and covariances A_j ≻ 0 (j = 1..k), whose mixture has mean μ, covariance C and centred third moment T. Following Graham (2612.00466, equation (1)), write l_j for the centred mean of component j (its mean minus μ, read as a linear form). The conditions are then

  (M)  Σ w_j l_j = 0,  C = Σ w_j (l_j² + A_j),  T = Σ w_j l_j (l_j² + 3A_j).

The mean μ plays no role (translate all means), so we write (C, T). Let m(C,T) be the least k. The real slice rank s = s_ℝ(T) is the least s with T = Σ_{i≤s} u_i B_i, u_i ∈ S_1, B_i ∈ S_2. Graham's Theorem 3 gives m = 1 when T = 0, and m ∈ {s+1, s+2} when T ≠ 0.

An invertible linear substitution of the variables preserves (M), positivity, weights and slice rank. We may therefore take C = I whenever convenient.

### Result 1 (two-component normal form). PROVED

**Theorem 1.** Let C ≻ 0 and T ≠ 0. The following are equivalent.
(a) (C, T) has a 2-component realization.
(b) There are a nonzero v ∈ S_1, a Q ∈ S_2 with T = vQ, and reals X, Y > 0 with
  P_1 := XC + Q − (XY(2X+Y)/27) v² ≻ 0  and  P_2 := YC − Q − (XY(X+2Y)/27) v² ≻ 0.

In that case one realization is: weights X/(X+Y) and Y/(X+Y); centred means (Y/3)v and −(X/3)v; covariances P_1/X and P_2/Y. In every 2-component realization the centred means are multiples of a linear factor v of T.

*Proof.* Put S = X+Y.

(b)⇒(a). The weights are positive and the covariances are positive definite. The first equation of (M) is (X/S)(Y/3)v − (Y/S)(X/3)v = 0. For the second, Σ w_j l_j² = (XY²+YX²)/(9S)·v² = (XY/9)v². Also Σ w_j A_j = (P_1+P_2)/S = C − (XY/9)v², since the v² coefficients of P_1 and P_2 add up to −XY·3S/27. The sum is C. For the third,

 Σ w_j l_j(l_j²+3A_j) = (v/S)·[ XY³v²/27 + Y·P_1 − X³Y v²/27 − X·P_2 ].

Now Y·P_1 − X·P_2 = S·Q + (XY/27)(−2XY−Y²+X²+2XY)v² = S·Q + XY(X²−Y²)v²/27. This cancels the remaining v² terms, so the sum is vQ = T.

(a)⇒(b). Let (w_1, w_2, l_1, l_2, A_1, A_2) realize (C,T). If l_1 = 0 then l_2 = 0 and T = 0, so l_1 ≠ 0 and l_2 = −(w_1/w_2) l_1. Put v = l_1, Y = 3 and X = 3w_1/w_2. Then w_1 = X/S, w_2 = Y/S, l_1 = (Y/3)v and l_2 = −(X/3)v. Define P_1 = X A_1 ≻ 0, P_2 = Y A_2 ≻ 0 and Q = P_1 − XC + (XY(2X+Y)/27)v². The second equation of (M) reads C = (XY/9)v² + (P_1+P_2)/S, which gives P_2 = YC − Q − (XY(X+2Y)/27)v². The computation in the first part used only these identities, and it gives T = vQ. ∎

The data (v, Q, X, Y) and (−v, −Q, Y, X) give the same conditions, with P_1 and P_2 swapped. A real cubic has s_ℝ = 1 iff it has a real linear factor, so Theorem 1 says that m(C,T) = 2 iff condition (b) holds for some linear factor v of T. A nonzero cubic has at most three linear factors up to scalars.

### Result 2 (threshold theorem, every slice rank). PROVED

**Lemma 2 (rescaling).** Suppose (w_j, l_j, A_j) satisfies (M) for (C, T), with real symmetric A_j that need not be definite. Let r > 0 and set
 l_j′ = r^{1/3} l_j,  A_j′ = (1 − r^{2/3}) C + r^{2/3} A_j.
Then (w_j, l_j′, A_j′) satisfies (M) for (C, rT).

*Proof.* Σ w_j l_j′ = 0. Next, Σ w_j(l_j′² + A_j′) = r^{2/3}(Σ w_j l_j² + Σ w_j A_j) + (1 − r^{2/3})C = C. Finally, Σ w_j l_j′(l_j′² + 3A_j′) = r Σ w_j l_j³ + 3r^{1/3}(1 − r^{2/3}) C·Σ w_j l_j + 3r Σ w_j l_j A_j = rT. ∎

If every A_j ≻ 0, then A_j′ ≻ 0 for every 0 < r ≤ 1, as a convex combination of positive-definite forms. Also A_j′ = r^{2/3}A_j − (r^{2/3} − 1)C ≻ 0 for r ≤ 1+ε with ε small. The directions of the centred means are unchanged.

**Theorem 2.** Let C ≻ 0, T ≠ 0 and s = s_ℝ(T). There is λ\* = λ\*(C,T) ∈ (0, ∞] such that m(C, λT) = s+1 for 0 < λ < λ\* and m(C, λT) = s+2 for λ ≥ λ\*. For s = 1 and a fixed linear factor v of T, the same holds for 2-component realizations with means along v, with a threshold λ\*_v. Then λ\* = max_v λ\*_v.

*Proof.* s_ℝ(λT) = s. Let Λ be the set of λ > 0 with m(C, λT) = s+1.

Λ is nonempty. Graham's proof of his Theorem 1 works over ℝ, as he notes. It takes a real decomposition T = Σ u_i B_i, centred means u_1, …, u_s, u_\* = −Σ u_i, weights 1/(s+1) and real symmetric covariances, possibly indefinite, and satisfies (M) for (C, T). Lemma 2 with r small makes every A_j′ positive definite, so small λ lie in Λ.

By Lemma 2 and the remarks after it, Λ is closed downwards and open. Hence Λ = (0, λ\*). For λ ∉ Λ, Graham's Theorem 3 gives m = s+2. The per-factor statement follows the same way, because Lemma 2 keeps the directions of the means. ∎

### Result 3 (when two components suffice at every scale). PROVED

**Theorem 3.** Let T ≠ 0 have s_ℝ(T) = 1 and let C ≻ 0. Then λ\*(C, T) = ∞ iff the real zero set {z ∈ ℝⁿ : T(z) = 0} is a hyperplane. Equivalently, there is a linear factor v with T = vQ, where Q is semidefinite and ker Q ⊆ ker v. The condition does not involve C.

*Equivalence of the two forms.* Suppose the zero set is a hyperplane {v = 0}. Then T vanishes on a real hyperplane, so its restriction there is the zero polynomial and v divides T: T = vQ. Q has no zeros off the hyperplane. The complement has two components, swapped by z ↦ −z, and Q(−z) = Q(z), so Q has one strict sign off the hyperplane. Hence ±Q ⪰ 0, and Qz = 0 forces Q(z) = 0, hence v(z) = 0.

Conversely, suppose Q ⪰ 0 (say) and ker Q ⊆ ker v. If v(z) ≠ 0 and Q(z) = 0, then z ∈ ker Q because Q ⪰ 0, contradicting ker Q ⊆ ker v. So T = vQ vanishes exactly on {v = 0}.

*Proof of the theorem.* Take C = I and write ν = |v|². By Theorem 2 it suffices to show, for each linear factor v with T = vQ: λ\*_v = ∞ iff Q is semidefinite with ker Q ⊆ ker v. By the symmetry after Theorem 1 we may orient v so that Q ⪰ 0 in the semidefinite case. Replacing T by λT replaces Q by λQ.

Sufficiency. Suppose Q ⪰ 0 and ker Q ⊆ ker v. On (ker Q)^⊥, Q is positive definite, so Q ⪰ εv² for some ε > 0. Let ρ > 0 be the largest eigenvalue of Q and fix λ > 0. Put Y = λρ + 1, and choose X ∈ (0,1] so small that XY(2X+Y)/27 ≤ λε and νXY(X+2Y)/27 ≤ 1/2. Then
 XI + λQ − (XY(2X+Y)/27)v² ⪰ XI + λ(Q − εv²) ≻ 0, and
 YI − λQ − (XY(X+2Y)/27)v² ⪰ (Y − λρ)I − (1/(2ν))v² ⪰ I − ½I ≻ 0.
Theorem 1 applies for every λ.

Necessity. (i) Suppose (X, Y) is feasible for λQ. Add P_1 and P_2: (X+Y)I − (XY(X+Y)/9)v² ≻ 0. Evaluated at the vector dual to v, this gives XYν < 9. From P_1 ≻ 0, λQ ≻ −XI + (XY(2X+Y)/27)v² ⪰ −XI. From P_2 ≻ 0, λQ ≺ YI − (XY(X+2Y)/27)v² ⪯ YI. So every eigenvalue of Q lies in (−X/λ, Y/λ). Since min(X, Y) < 3/√ν, for each feasible λ either all eigenvalues exceed −3/(√ν λ) or all are below 3/(√ν λ). If arbitrarily large λ are feasible, one alternative holds for arbitrarily large λ, and Q ⪰ 0 or Q ⪯ 0.

(ii) Orient so that Q ⪰ 0, and note Q ≠ 0. Suppose some z has Qz = 0 and v(z) ≠ 0. Evaluate P_1 ≻ 0 at z: X|z|² > (XY(2X+Y)/27)v(z)², so Y² < Y(2X+Y) < K := 27|z|²/v(z)². Evaluate P_2 ≻ 0 at a unit eigenvector u of Q with eigenvalue ρ > 0: Y − λρ > 0. Hence λ < √K/ρ, and λ\*_v < ∞. ∎

Examples. x³, and x(x²+y²), have zero set {x = 0}, so λ\* = ∞. For xy², xyz and x(x+y)², λ\* < ∞. In one variable every nonzero T = ax³ has zero set {0}, so two components realize every univariate (mean, variance > 0, third central moment).

### Result 4 (exact thresholds). PROVED

**Theorem 4.** Let C = I on ℝⁿ = ℝ ⊕ ℝ^{n−1}, with coordinates (x, y). Let T = x·q(y), where q ≠ 0 is a quadratic form in y alone. Put p = max(0, largest eigenvalue of q), q′ = max(0, −smallest eigenvalue of q) and m = max(p, q′). Then

 λ\*_x(I, T) = 3√3 / √(m² + 2pq′).

If rank q ≥ 3, then x is the only linear factor of T and λ\*(I, T) = λ\*_x. In addition:
 λ\*(I, xyz) = 6,  λ\*(I, xy²) = 3√3.

*Proof.* With v = x and Q = λq, which does not involve x, both forms in Theorem 1 are block diagonal for ℝ ⊕ ℝ^{n−1}:
 P_1 = [X − XY(2X+Y)/27] ⊕ (XI + λq),  P_2 = [Y − XY(X+2Y)/27] ⊕ (YI − λq).
They are positive definite iff X > λq′, Y > λp, Y(2X+Y) < 27 and X(X+2Y) < 27. Both left sides increase in X and in Y. So a feasible point exists iff the two strict inequalities hold at (X, Y) = (λq′, λp): any feasible point dominates that corner, and a strict inequality at the corner survives a small increase of both coordinates. At the corner the inequalities read λ²p(p+2q′) < 27 and λ²q′(q′+2p) < 27, that is, λ²(m²+2pq′) < 27.

A real quadratic form of rank ≥ 3 has no linear factor over ℂ, since a product of two linear forms has rank ≤ 2. So x is then the only linear factor of T.

For xyz: q = yz has eigenvalues ±½, so p = q′ = m = ½ and λ\*_x = 3√3/√(3/4) = 6. Permuting the coordinates preserves I and xyz, so the factors y and z give the same value. Hence λ\* = 6.

For xy²: the factor x has q = y², so p = 1, q′ = 0 and λ\*_x = 3√3. For the factor y, T = y·(cxy) with Q = cxy, which involves y. In the basis (y, x),
 P_1 = [[X − XY(2X+Y)/27, c/2], [c/2, X]],  P_2 = [[Y − XY(X+2Y)/27, −c/2], [−c/2, Y]].
Positivity requires X²(1−a) > c²/4 and Y²(1−b) > c²/4, where a = Y(2X+Y)/27 < 1 and b = X(X+2Y)/27 < 1. Put G = XY. Then a+b = (X²+4XY+Y²)/27 ≥ 2G/9, so (1−a)(1−b) ≤ (1 − (a+b)/2)² ≤ (1 − G/9)², with 1 − G/9 > 0. Multiplying, c⁴/16 < G²(1 − G/9)² ≤ (9/4)². So c < 3, and λ\*_y ≤ 3. In fact λ\*_y = 3, attained in the limit X = Y = √(9/2). Hence λ\*(I, xy²) = max(3√3, 3) = 3√3. ∎

Explicit form at the threshold of Graham's example. Take C = I, T = c·xyz with 0 < c < 6, and any X ∈ (c/2, 3). The two components have weights ½, ½; centred means ±(X/3)e_1; and covariances I ± (c/X)·(yz-part) − (X²/9)e_1e_1^T. Here the yz-part is the matrix with ½ in the yz and zy entries, so (c/X) times it has eigenvalues ±c/(2X) on the yz-plane. For c ≥ 6 no two-component mixture exists. Graham's T = 12xyz sits at twice the threshold.

### Result 5 (sharpness in two variables). PROVED

**Corollary 5.** For every n ≥ 2 and every C ≻ 0 there are cubics T with s_ℝ(T) = 1 and m(C, T) = 3. For instance, with C = I and T = 6xy² (6 > 3√3), three positive Gaussian components are necessary and sufficient. So Graham's "in two variables three suffice" (2612.00466, last paragraph of §3) is sharp. When n = 1, two components always suffice.

*Proof.* Change variables so that C = I. Then apply Theorem 4 (embed xy² in the first two coordinates when n > 2; the zero set is not a hyperplane) and Graham's Theorem 3 for the upper bound 3. For n = 1 use Theorem 3. ∎

## What is new relative to the sources

1. Theorem 1 gives a closed two-parameter criterion for two components. The source treats only xyz, by an ad hoc eigenvalue argument.
2. Theorem 2 shows that the s+1 versus s+2 dichotomy is a scale threshold in every slice rank. The source does not observe this.
3. Theorem 3 decides exactly when two components suffice at all scales: the real zero set of T is a hyperplane, independent of C.
4. Theorem 4 gives exact thresholds: 6 for xyz (the source's 12xyz is twice that), 3√3 for xy², and a closed formula for x·q(y).
5. Corollary 5 shows that three components are needed in two variables. The source only proved that three suffice.

## Enumeration-only data

The program gmix_check.cpp, beside this report, was compiled with g++ -O2 -std=c++17 and runs in under a second.
- The identities of Theorem 1, from 2000 random raw parameter sets (weights, centred means along e_1, random positive-definite 3×3 covariances), evaluated at random points: maximum relative error 1.9·10⁻¹⁵.
- Grid search over (X, Y) for T = c·xyz with factor x: feasible at c = 5.80 and 5.95 (linear grid with step 0.01), infeasible at 6.05 and 6.20.
- T = c·xy²: factor x feasible at c = 2.9, 3.1, 5.1 and infeasible at 5.3; factor y feasible at 2.9 and infeasible at 3.1. This matches 3√3 ≈ 5.196 and 3.
- T = λx(x²+y²): feasible at λ = 1, 10, 40 on a logarithmic grid.

## Open questions

1. (s ≥ 2.) For s_ℝ(T) = s ≥ 2, is λ\*(C,T) = ∞ characterized by a condition on the real zero set of T, for example that it is a union of real points of the linear space cut out by the u_i in some decomposition? Is it again independent of C? OPEN.
2. For every s ≥ 1 and n ≥ s+1, is there T with s_ℝ(T) = s and λ\*(I,T) < ∞? That would give m = s+2 in every slice rank. OPEN for s ≥ 2.
3. Give a closed form for λ\*(I, T) for an arbitrary binary cubic. Theorem 1 reduces this to a two-parameter semialgebraic optimization with 2×2 determinants. OPEN.
