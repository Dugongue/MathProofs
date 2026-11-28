# Shadow simplex under bounded convex-body and spherical perturbations

The November 24 linear-programming preprints distinguish solving a linear program from reaching its optimum by short walks on a prescribed polytope. This note gives a positive result for a specified perturbation model. It also bounds the probability that a long walk between fixed objective extrema survives such perturbations. The sphere calculation uses the same rotation-invariant laws as the portfolio's spherical Hanner work. It uses the explicit spherical projection density directly.

## Uniform noise on convex bodies

**Theorem 1.** Let \(d\ge2\), \(D=d+1\), and \(n\ge D\). Consider
\[
\max c^{\mathsf T}x\quad\text{subject to }Ax\le b,\qquad c\ne0.
\]
For each of its \(n\) rows \((a_i,b_i)\in\mathbb R^D\), fix a center of norm at most one and add an independent perturbation uniform on a convex body \(K_i\) satisfying
\[
\sigma B_D\subseteq K_i\subseteq R B_D,\qquad 0<\sigma\le R .
\]
Here \(B_D\) is the unit Euclidean ball. The bodies may differ and need not be symmetric. A dimension-by-dimension shadow simplex method followed by the standard extra-variable interpolation solves the perturbed problem, including infeasibility and unboundedness, with expected number of pivots at most
\[
O\!\left(n^2 D^{9/2}\frac{(1+R)^2}{\sigma^2}\right).
\tag{1}
\]
The theorem applies to independent uniform entries in each perturbation row on \([-\sigma,\sigma]\), by taking \(R=\sigma\sqrt{D}\).

### Proof of the perturbation bound

For \(K=K_i\), let \(L=2Dn/\sigma\) and introduce the auxiliary density
\[
f_K(z)=Z_K^{-1}\exp(-L\operatorname{dist}(z,K)).
\]
Distance to \(K\) is 1-Lipschitz. The density is therefore \(L\)-log-Lipschitz. Orthogonal projection to any coordinate subspace preserves this log-Lipschitz bound by integrating the pointwise density ratio along parallel fibers. The same is true after a reflection. In the following estimates all constants are absolute.

Since \(K+tB_D\subseteq (1+t/\sigma)K\), layer integration gives
\[
Z_K=\int_0^\infty L e^{-Lt}\operatorname{vol}(K+tB_D)\,dt
\le \operatorname{vol}(K)\frac{L}{L-D/\sigma}.
\tag{2}
\]
The inclusion follows from \(\sigma B_D\subseteq K\) and convexity. The conditional law given \(z\in K\) is the original uniform law on \(K\). Its conditioning event has probability at least \(1-1/(2n)\), so the event for all \(n\) independent rows has probability at least \(1/2\). Every nonnegative cost under the original noise therefore has expectation at most twice its expectation under the auxiliary noise.

Set \(\ell=L-D/\sigma\). Applying the same layer integral on the event \(\operatorname{dist}(z,K)\ge t\) gives
\[
\mathbb P_{f_K}(\|z\|\ge R+t)\le 2e^{-\ell t}\qquad(t>0).
\tag{3}
\]
Thus \(\|\mathbb E_{f_K}z\|\le R+2/\ell\). About the mean, the norm of the noise has tail at most \(2e^{-\ell t}\) beyond \(2R+2/\ell+t\). The same estimate holds for every centered projected marginal. The reflected augmented rows \((a_i,1-b_i)\) have deterministic centers of norm at most two, so the means of every projected or reflected row have norms \(O(1+R)\). Scaling all rows in a shadow by the same factor \(C(1+R)\) puts their means in the unit ball without changing the shadow's face count.

Apply the parametrized shadow bound of Dadush and Huiberts to a fixed two-dimensional section of the convex hull of the scaled rows in any dimension \(3\le k\le D\). Their bound is \(O(k^{3/2}(L'/\tau)(1+\mathcal R)(1+r_n))\). Here \(L'\) is the log-Lipschitz constant after scaling, \(\tau^2\) is the infimum of variances on every line, \(\mathcal R\) is the norm cutoff at probability \(1/(k\binom nk)\), and \(r_n\) is their integrated directional tail parameter. In our case \(L'=O(L(1+R))\) and \(\tau\ge1/(\sqrt e L')\) by their line variance lemma. Equation (3) gives \(\mathcal R=O(1)\), since an extra \(\ell^{-1}\log(2D n^D)=O(R)\) before scaling suffices. At that cutoff the integrated directional tail in scaled units is at most \(1/(D n^D\ell S)\), where \(S=C(1+R)\) is the common divisor of the rows. Since \(\ell S\ge Dn\) for \(C\ge1\), taking \(r_n\) to be the larger of the cutoff and 1 gives \(r_n=O(1)\). This yields a shadow bound
\[
O\!\left(k^{3/2} D^2n^2(1+R)^2/\sigma^2\right).
\tag{4}
\]
All uses of the parametrized bound have independent rows with positive continuous marginal densities. [Dadush and Huiberts, Lemma 20 and Theorem 22](https://ir.cwi.nl/pub/27180/main.pdf)

### From fixed shadows to a complete algorithm

First solve \(Ax\le\mathbf1\) with the original objective by Borgwardt's dimension-by-dimension algorithm. It starts with a one-variable interval and takes a coordinate ordering fixed by \(c\), with its first coefficient nonzero. When the next coordinate is freed, the previous truncated objective and the new coordinate direction span a fixed shadow plane. The pivot bound is the sum over these shadows of their vertex counts. Each such shadow vertex count is bounded by the number of edges of the corresponding fixed plane section of the convex hull of the projected rows. In two dimensions the trivial bound is \(n\). The genericity needed for these bounds holds almost surely by absolute continuity. [Dadush and Huiberts, Lemma 11 and Theorem 49](https://ir.cwi.nl/pub/27180/main.pdf)

If the unit problem is unbounded in direction \(c\), it yields \(u\) with \(Au\le0\) and \(c^{\mathsf T}u>0\). Almost surely every set of at most \(d\) rows of \(A\) is linearly independent. The rows with \(a_i^{\mathsf T}u=0\) therefore number at most \(d-1\), since they lie in \(u^\perp\). Solve their independent equations \(a_i^{\mathsf T}x=b_i\). For all remaining rows, \(a_i^{\mathsf T}u<0\), so translating \(x\) sufficiently far along \(u\) supplies a feasible point for the original program. The point and ray certify unboundedness with no extra pivots. A ray discovered in a coordinate restriction works as well after padding it with zeros.

If the unit problem has an optimum, follow the shadow in the fixed plane generated by \((c,0)\) and the coordinate for \(\lambda\) on
\[
Ax+(1-b)\lambda\le\mathbf1,\qquad 0\le\lambda\le1 .
\]
The path starts at a known optimum on \(\lambda=0\). Its last vertex is optimal over \(\lambda=1\) when that slice is feasible, and otherwise certifies that the original problem is infeasible. Projection commutes with cutting by the displayed slab, since its normals lie in the shadow plane. The slab adds at most four shadow vertices, so (4) also bounds this phase up to that additive constant. Summing \(O(D)\) applications of (4) and using (2) proves (1) for all pivot counts in these runs. [Dadush and Huiberts, Lemma 48 and the two-phase interpolation argument](https://ir.cwi.nl/pub/27180/main.pdf)

## Projected sphere noise with logarithmic dependence on the number of constraints

**Theorem 2.** Let \(n\ge d\ge3\), let \(V_i\) be independent uniform points on \(S^{m-1}\), and let \(\pi:\mathbb R^m\to\mathbb R^d\) be an orthogonal coordinate projection. Fix arbitrary \(a_i^0\) of norm at most one, let \(m\ge 256d\log n\), and set
\[
a_i=a_i^0+\sigma\sqrt m\,\pi V_i,\qquad
Q=\operatorname{conv}(a_1,\ldots,a_n).
\]
For every fixed two-dimensional linear subspace \(W\),
\[
\mathbb E |\operatorname{edges}(Q\cap W)|
\le O\!\left(
\frac{d^2\sqrt{\log n}}{\sigma^2}
(d^{5/2}+d^2)\frac{\log n}{\sigma}
+d^{5/2}(\log n)^{3/2}
\right).
\tag{5}
\]
Equivalently the bound is \(O(d^2\sqrt{\log n}\,\sigma^{-2}(1+\sigma\sqrt{d\log n})(1+\sigma\sqrt{\log n}))\). The perturbations have covariance \(\sigma^2 I_d\) and deterministic norm bound \(\sigma\sqrt m\). Taking \(m=\lceil256d\log n\rceil\) gives bounded spherical noise with the same order of fixed-shadow bound as the Gaussian parametrized analysis.

### Proof

In units of \(\sigma\), the projected sphere density has radial profile
\[
e^{-\phi(v)}=(1-v^2/m)^{(m-d-2)/2},\quad 0\le v<\sqrt m .
\]
This follows by integrating the uniform sphere over the complementary coordinate spheres, or from the beta law of the squared projection. Write \(r=8\sqrt{d\log n}\). Keep \(\phi\) on \([0,r]\) and extend it as its tangent line for \(v\ge r\), forming a convex \(C^1\) potential \(\psi\). The auxiliary unnormalized density \(e^{-\psi(v)}\) dominates the original everywhere. Since \(m\ge4r^2\) and \((m-d-2)/2\in[m/4,m/2]\), it has the properties
\[
\phi(v)\ge v^2/4\ (v\le r),\quad
\phi(v)\le v^2\ (v\le\sqrt d),\quad
\phi'(r)\in[r/2,4r/3].
\]
The radial profile tail, divided by the entire radial integral, satisfies
\[
\mathbb P_\psi(v\ge r+t)\le n^{-8d}e^{-rt/4}\qquad(t\ge0).
\tag{6}
\]
To check this, the numerator is at most \(4r^{d-2} e^{-r^2/4}e^{-rt/4}\), by using \((r+s)^{d-1}\le r^{d-1}e^{(d-1)s/r}\) for \(s\ge0\). The denominator is at least \(e^{-d}d^{d/2}/d\) by restricting \(v\) to \([0,\sqrt d]\). Their ratio at \(t=0\) is at most \(n^{-8d}\), since \(\tfrac12\log(64\log n)+1\le 8\log n\) for \(n\ge3\). The original and auxiliary unnormalized densities agree on \(v\le r\), so the ratio of original to auxiliary normalizing integrals is at least \(1-n^{-8d}\). Product density domination over the \(n\) rows transfers any nonnegative cost from the auxiliary laws with a factor at most two.

The centered auxiliary law in the original units is \(O(r/\sigma)\)-log-Lipschitz. Its potential \(z\mapsto\psi(|z|/\sigma)\) has Hessian bounded above by \(C\sigma^{-2} I\) almost everywhere. Inside the cutoff this follows by computing the radial Hessian eigenvalues \(\phi''(v)\) and \(\phi'(v)/v\) with \(v^2/m\le1/4\). Outside, it follows from linearity and \(\phi'(r)/v\le4/3\). On every line, the potential \(g\) thus satisfies
\[
g(t+s)\le g(t)+g'(t)s+C s^2/(2\sigma^2).
\]
Choose the half-line where \(g'(t)s\le0\) and integrate. The normalized density restricted to that line is bounded above by \(C'/\sigma\). A distribution with such a bound assigns at most half its mass to a sufficiently short interval of length \(c\sigma\) around its mean, so its variance is at least \(c'\sigma^2\). Hence the line parameter in the parametrized shadow bound has \(\tau\ge c''\sigma\).

The norm cutoff \(\mathcal R\) is at most \(\sigma r\), by (6). For the directional parameter, each \(\sqrt m\,\pi V_i\) has one-dimensional marginals with tails bounded by \(2e^{-t^2/2}\). Indeed, the even moments of a normalized sphere coordinate are at most the corresponding standard Gaussian moments, as follows from the beta integral, and odd moments vanish. The moment generating function comparison then gives the tail bound. For the auxiliary law restricted to \(v\le r\), its mass on any directional tail is bounded by that for the original law, by the normalizing integrals. The contribution to the integrated tail from \(v>r\) is at most \(\sigma(r+4/r)n^{-8d}\) by (6). Thus \(r_n=O(\sigma\sqrt{\log n})\) by integrating the Gaussian tail starting at \(4\sigma\sqrt{\log n}\). Substituting \(L=O(r/\sigma)\), the lower bound on \(\tau\), and these two tail parameters into the parametrized shadow bound proves (5).

## A consequence for persistence of long walks

For fixed objective directions \(c_1,c_2\) lying in \(W\), use the perturbed unit polyhedron \(P=\{x:a_i^{\mathsf T}x\le1\}\) from Theorem 2. Whenever \(P\) is bounded, the generic shadow traces an edge path from the \(c_1\)-optimum to the \(c_2\)-optimum of length at most the number of edges in \(Q\cap W\). This also applies to opposite objectives by choosing any fixed two-plane containing them and tracing a half-circle of directions. It follows that the probability that \(P\) is bounded and the two optima have distance at least \(s\), measured either by edges or by moves across faces of dimension at most a prescribed positive integer, is at most the right side of (5) divided by \(s\). This implication uses only polarity and Markov's inequality. It applies to fixed objective extrema as in the announced Hirsch examples. [OpenAI, Superpolynomial graph diameter of simple polytopes](https://github.com/openai/math/blob/main/preprints/Superpolynomial-graph-diameter-of-simple-polytopes-November-24-2026/paper.pdf)

## Sources and status

These perturbation proofs use the published shadow bound and simplex initialization, and are independent of the November 24 strongly polynomial LP algorithm. The transfer through an auxiliary density and the two bounded-noise specializations are informal results. The literature reviewed includes the bounded-noise question in Dadush and Huiberts and Gaussian bounds in newer works. Priority remains provisional. The bounds concern continuous perturbations and arithmetic-model pivots.

- [Gil Kalai's November 28 discussion](https://gilkalai.wordpress.com/2026/11/28/the-polynomial-hirsch-conjecture-is-false-and-other-big-news-on-linear-programming/)
- [OpenAI, Strongly polynomial linear programming](https://github.com/openai/math/blob/main/preprints/Strongly-polynomial-linear-programming-November-24-2026/paper.pdf)
- [Dadush and Huiberts, A Friendly Smoothed Analysis of the Simplex Method](https://ir.cwi.nl/pub/27180/main.pdf)
- [Bach and Huiberts, Optimal Smoothed Analysis of the Simplex Method](https://arxiv.org/abs/2504.04197)
