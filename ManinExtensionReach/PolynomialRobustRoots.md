# Robust roots of rational polynomial systems on a fixed cube

Let $Q=[0,1]^m$. For continuous functions $F:Q\to\mathbb R^n$ and $g:Q\to\mathbb R$, a simultaneous solution means $F(x)=0$ and $g(x)\le0$. Give pairs of functions the uniform distance induced by the pointwise norm $\max(\|F\|_1,|g|)$. The robustness $\rho(F,g)$ is the supremum of the nonnegative radii for which every continuous perturbation of the pair in the closed ball has a simultaneous solution. Set the supremum to zero when no such radii exist.

**Theorem.** Fix even $n\ge6$ with $n\ne8$. Put $D=2n-2$ and $m=2D+1=4n-3$. The following promise problem is coNP-complete. The input is $n$ rational polynomials $F_i$ and one rational polynomial $g$ on the fixed cube $Q$, each encoded by its full tensor-product Bernstein coefficient list of the same stated degree $N\ge1$ in each variable. Every listed coefficient lies in $[-1,1]$. Distinguish
$$
\rho(F,g)\le\tfrac14
\qquad\text{from}\qquad
\rho(F,g)\ge\tfrac34,
$$
with the high-robustness case as YES. The hardness reduction produces ordinary rational polynomials of polynomial bit size also in dense monomial encoding. For every fixed $0<\varepsilon<1/2$ it can instead achieve the gap $\rho\le\varepsilon$ versus $\rho\ge1-\varepsilon$. In particular six equations and one inequality suffice on a fixed $21$-cube. The same classification applies to the radius-half test under the stated promise if perturbations are restricted to rational polynomial functions of arbitrary degree.

The input model is an explicit list of rational polynomial coefficients on a cube with fixed ambient dimension. The polynomial bound is in the usual bit model. Degrees of the output polynomials can grow with the source instance.

The starting point is the sharp PL result obtained from extension into $S^{n-1}$. On a finite $D$-dimensional simplicial complex $K$, robust satisfiability for rational simplexwise-affine $f:K\to\mathbb R^n$ in the $\ell_1$ norm is coNP-complete, with hard instances of robustness exactly zero or exactly one. In those instances the vertex values of $f$ have $\ell_1$ norm at most one. The PL result also gives coNP membership for every fixed source-dimension bound at least $D$. [First-unstable trichotomy, robust zeros section](https://github.com/Dugongue/MathProofs/blob/6ac8a360b14af45687c9c1dd5e942fa5f156b7ad/ManinExtensionComplexity/FirstUnstableTrichotomy.md#robust-zeros-of-rational-piecewise-linear-maps)

Franek and Krčál use PL inequalities to embed undecidable robust-satisfiability problems on boxes, and use polynomial density for a broader undecidability result. Here fixed-dimensional rational geometry and a quantitative approximation are what preserve polynomial bit complexity and the constant gap. [Franek–Krčál, §§4–5](https://arxiv.org/html/1402.0858#S4)

## 1. Realizing the hard pair on a quantitatively controlled cube

Number the vertices of $K$ by $1,\ldots,v$, set $a=v+1$, and send vertex $i$ to $(i/a,(i/a)^2,\ldots,(i/a)^m)$ in the interior of $Q$. The union of the vertices of any two simplices has at most $2D+2=m+1$ elements. Their affine independence follows from the Vandermonde determinant. Thus the intersection of their geometric simplices is exactly their common face and the simplicial realization is an embedding. Coordinates of the image vertices have numerators and denominators at most $a^m$.

Construct a rational triangulation of $Q$ containing the embedded $K$ as a subcomplex. For each embedded simplex compute equations for its affine hull. Extend its barycentric coordinate forms to affine forms on the ambient space using any independent coordinate minor. Insert the affine hull hyperplanes and the barycentric-zero hyperplanes into an arrangement clipped to $Q$. Their sign cells refine every simplex of $K$. With dimension fixed, all these coefficients can be scaled to integers of magnitude $v^{O_m(1)}$ by determinants of fixed size and common denominators of a bounded number of entries. The number of hyperplanes is linear in the number of input simplices up to a dimension-dependent factor. One can construct the clipped arrangement by successively splitting its cells, using rational fixed-dimensional linear feasibility. The number of faces is polynomial for fixed $m$. Its vertices are intersections of at most $m$ independent active planes, so Cramer's rule gives numerators and denominators of magnitude $v^{O_m(1)}$.

Triangulate each polyhedral cell by pulling with the same vertex order, ensuring agreement on common faces. This uses only the arrangement vertices. A triangulation using existing vertices has at most the number of possible $(m+1)$-subsets of those vertices in full dimension, and the same polynomial bound across lower dimensions. Take one barycentric subdivision of this triangulation. The copy of $K$ is now full, meaning that each simplex with all vertices in $K$ belongs to $K$. Each new vertex averages at most $m+1$ old vertices, so all geometric vertex numerators and denominators still have magnitude $v^{O_m(1)}$.

Give the vertices of this final triangulation weight $1$ on $K$ and $0$ off $K$, and extend linearly to a function $w:Q\to[0,1]$. On $w>0$, normalize the barycentric coordinates at marked vertices by their sum $w$. This gives a continuous map $R$ to $K$ that restricts to the identity on $K$. Fullness guarantees that the selected face actually lies in $K$. Set
$$
F_0(x)=
\begin{cases}
w(x)f(R(x)) & w(x)>0,\\
0 & w(x)=0,
\end{cases}
\qquad g_0(x)=1-2w(x).
$$
The vector map $F_0$ is simplexwise affine, since $f$ is affine on every marked face and $w$ cancels the coordinate normalization. It has $\ell_1$ norm at most one, and $|g_0|\le1$.

These maps have individually computable Lipschitz bounds of magnitude polynomial in the input size. On each full-dimensional simplex of the final triangulation the inverse edge matrix has magnitude $v^{O_m(1)}$. Clearing its bounded number of polynomially bounded denominators makes this a fixed-order integer determinant calculation. The vertex values of every scalar component lie in $[-1,1]$, so its affine gradient has the same polynomial bound. The maximum of the $\ell_1$ sizes of these gradients is a Lipschitz bound in the source $\ell_\infty$ metric. A segment within the cube can be split into its finitely many pieces in the triangulation. All rational values of $f$ at new vertices are computed by the original simplexwise affine formulas and have polynomial bit length. This uses a bound on the *magnitude* of the geometric denominators, stronger than a bound on their bit length.

## 2. The cube construction preserves the exact PL gap

If the original $f$ has robustness one, every radius-one perturbation of $(F_0,g_0)$ has a solution on $K$: its vector restriction has a zero there and the perturbed scalar value is at most zero since $g_0|_K=-1$. The hard starting family is robust at the endpoint one. At each larger radius a positive uniform shift of $g_0$ removes all feasible points, so the new robustness is exactly one.

On the zero-robustness inputs, for arbitrarily small $\eta>0$ choose a continuous root-free $f'$ on $K$ within $\eta$ in uniform $\ell_1$ distance. Replace the vector map by $w f'\circ R$ on $w>0$ and by zero on $w=0$. The result is continuous at $w=0$ because $f'$ is bounded on the compact $K$. Its error is at most $\eta$. For any chosen radius $r>0$, shift $g_0$ upward by $r$. The feasible set is contained in $w\ge(1+r)/2$, where the vector perturbation is root-free. Choose $\eta\le r$. This removes every solution with a continuous perturbation at any positive radius, giving robustness exactly zero.

Robustness changes by at most the uniform distance between pairs. The triangle inequality includes the radius-$(r-\delta)$ ball about one pair in the radius-$r$ ball about a second pair when their distance is at most $\delta$. Swapping them gives both inequalities after taking suprema. In particular an approximation with error at most $1/8$ preserves a gap between robustness at most $1/8$ and robustness at least $7/8$.

## 3. Rational polynomial approximation in polynomial bit time

For a scalar $L$-Lipschitz function $u$ on $Q$, the tensor-product Bernstein polynomial of degree $N$ in each variable has coefficients $u(j_1/N,\ldots,j_m/N)$ in its Bernstein basis. At $x\in Q$ it equals the expectation of $u(J_1/N,\ldots,J_m/N)$ where the $J_i$ are independent binomial variables with parameters $(N,x_i)$. Hence
$$
|B_Nu(x)-u(x)|
 \le L\,\mathbb E\left[\max_i|J_i/N-x_i|\right]
 \le \frac{mL}{2\sqrt N},
$$
using the variance of each binomial distribution.

Use a common integer upper bound $L$ for the scalar Lipschitz constants of all $F_{0,i}$ and $g_0$. Taking $N\ge16n^2m^2L^2$ makes the scalar errors at most $1/(8n)$, so the error of the pair in the prescribed norm is at most $1/8$. The number $(N+1)^m$ is polynomial in the source input because $m$ is fixed and $L$ has polynomial magnitude. Evaluate the rational sample at each grid point by locating an input simplex and using its affine coordinates. All coefficients lie in $[-1,1]$, and their bit lengths are polynomial. Dense monomial conversion uses $\binom Nk x^k(1-x)^{N-k}$ in each variable, with binomial coefficients of $O(N)$ bits and a polynomial number of terms and arithmetic operations for fixed $m$. Thus monomial conversion also has polynomial total bit cost. Using $N$ larger by a fixed factor gives any fixed error gap as claimed.

## 4. Why the normalized Bernstein promise problem is in coNP

For arbitrary input in the stated bounded-coefficient Bernstein model, the derivative in any coordinate is $N$ times a convex combination of adjacent coefficient differences. Its absolute value is therefore at most $2N$. Every scalar component has $\ell_\infty$ Lipschitz constant at most $2mN$. The pair has Lipschitz constant at most $2mnN$ in the combined norm. Subdivide $Q$ into uniform cubes of mesh at most $1/(16mnN)$, triangulate by a fixed coordinate order, evaluate the exact polynomial at all vertices, and interpolate. This rational PL pair has uniform error at most $1/8$. Evaluation and the number of simplices have polynomial bit complexity, since the source dimension and the number of output components are fixed and the input lists all coefficients.

At radius $r=1/2$ the PL test now gives the correct promise decision. Indeed, low robustness at most $1/4$ remains below $1/2$ after an error of $1/8$, and high robustness at least $3/4$ remains above $1/2$. For the PL pair $(F_1,g_1)$ let $U=\{g_1\le -r\}$. The pair is robust at radius $r$ precisely when $F_1|_U$ is robust at radius $r$ on $U$. In one direction, every perturbation of the scalar inequality still accepts each point of $U$. In the other direction shift $g_1$ upward by $r$. Extend any root-free bounded correction of $F_1|_U$ continuously off $U$ using coordinatewise Tietze extension and then pointwise radial projection onto the $\ell_1$ ball of radius $r$. Radial projection fixes the correction on $U$, so this produces a valid root-free perturbation of the mixed system. A rational level cut triangulates $U$ with polynomial bit complexity at fixed dimension. The previous PL robust-satisfiability theorem puts the resulting decision in coNP. [Franek–Krčál, Lemma 3.7](https://arxiv.org/html/1402.0858#S3)

Finally the restriction to rational polynomial perturbations at radius $1/2$ has the same answer on the promise classes. On the high side all continuous perturbations qualify. On the low side one can choose a continuous perturbation with radius strictly between $1/4$ and $1/2$ and with no solution. On the compact cube, the maximum of the vector norm and the positive part of the scalar value then has a strictly positive minimum. Approximate the perturbation by rational polynomials, using sufficiently high Bernstein degree and rational approximations of the sample coefficients. A sufficiently small uniform error preserves both the absence of solutions and the radius bound.

## 5. Two further input restrictions

**Pure equations on a triangulated domain.** The same normalized Bernstein promise problem is coNP-complete with just the $n$ equations if the input domain is an explicitly embedded rational $D$-dimensional simplicial complex in $Q$. For hardness use the restriction of the polynomial approximation of $F_0$ to the original rationally embedded $K$, where $F_0=f$. For membership intersect the input simplices with the uniform mesh of Section 4 and triangulate the cells by a common pulling order. Each cell lies inside a mesh cube, so the Lipschitz interpolation error has the same bound. This gives the polynomial reduction to the pure PL problem at radius $1/2$. In the six-output case the input complex has dimension ten in the fixed ambient dimension twenty-one.

**Fixed degree on the cube.** For fixed $m$, even $n\ge4$, and fixed total-degree bound $b$, the exact rational-radius problem for $n$ polynomial equations and one polynomial inequality on $Q$ is in P in the coefficient and radius bit length. Preprocessing may depend on all three bounds.

In fact, regard all polynomial coefficients and $r>0$ as parameters. Over each parameter point take the compact pair
$$
X=\{x\in Q:g(x)\le-r,\ \|F(x)\|_1\le r\},\qquad
A=\{x\in X\mid \|F(x)\|_1=r\}.
$$
The mixed-perturbation equivalence of Section 4 and the robust extension criterion identify robustness at $r$ with failure of extension to $X$ of the radial map on $A$. Hardt's semialgebraic triviality theorem gives a finite partition of the parameter space, with trivialisations of $X$ compatible with $A$. Refine by connected components. On each piece the pair is fixed up to homeomorphism, and the normalized maps on its marked fibre vary continuously under the trivialisation. A path between parameter points gives a homotopy of the resulting maps on the fixed $A$, so extension existence is constant by homotopy extension for the compact semialgebraic pair. [Hardt, semialgebraic local triviality](https://doi.org/10.2307/2374240) · [Franek–Krčál, Lemmas 3.3 and 3.7](https://arxiv.org/html/1402.0858#S3)

One can precompute this partition over real algebraic numbers. For example, enumerate finite descriptions of semialgebraic partitions and compatible trivialisation graphs and test the partition, fibre homeomorphism and compatibility statements by real quantifier elimination. Existence over the real algebraic numbers follows from the semialgebraic theorem and first-order transfer of each fixed finite formula with its finite list of coefficients. Connected components and algebraic sample points can be computed during preprocessing. At each sample, triangulate the compact semialgebraic pair, use a simplicial approximation to its normalized map, and apply decidability of extension to the odd sphere $S^{n-1}$. The triangulations and approximations can also be found by enumeration and semialgebraic certificates for homeomorphism and the star condition. All these operations concern the fixed parameter family. The online algorithm only evaluates signs in a fixed finite list of fixed-degree polynomials with real algebraic coefficients at rational input parameters. Exact sign determination has polynomial bit cost. This gives the bounded-degree positive result and explains why the hardness theorem allows polynomial degree to grow. [Vokřínek, odd-sphere extension](https://arxiv.org/abs/1401.3758)

## Verification

The geometry, approximation and complexity conclusions are written proofs. The companion Lean source checks the metric radius transfer used to preserve the promise gap.
