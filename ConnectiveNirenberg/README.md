# The Nirenberg problem through real projective quadrics

Which smooth real functions $K$ on the unit two-sphere are Gaussian curvatures of smooth metrics $e^{2u}g_0$ conformal to its round metric? These notes give a proposed exact characterization and separate results on deciding existence, counting solutions and understanding limits. For background on the question see M. Struwe, [“Bubbling” and Topological Degeneration in the Calculus of Variations, Section 4](https://link.springer.com/article/10.1007/s00032-022-00370-1).

## The test for arbitrary smooth data

Write $V_N$ for the spherical harmonics through degree $N$, $\Pi_N$ for orthogonal projection, and $F(a)=a^2+a\Delta a-|\nabla a|^2$. Set $b_N=\lceil\sqrt N\rceil$, or take any prescribed nonnegative integer sequence tending to infinity. Form the common real projective zeros
$$
 \Pi_N F(a)=t^2\Pi_N K,\qquad \Pi_N(af)=t^2\cdot1,\qquad
 [a:f:t]\in\mathbb P(V_{N+b_N}\oplus V_N\oplus\mathbb R).
$$
Among these zeros let $T_N$ be the largest value of
$$
 \frac{t^2}{t^2+\|a\|_{H^3}^2+\|f\|_2^2}.
$$
Each level uses only the prescribed moments through degree $N$. The structural data are rational in rational harmonic bases with normalized area. The ratio is the squared sine of the angle from the hyperplane $t=0$ in the indicated metric.

**The criterion is that $\lim_N T_N>0$.** The limit exists for every smooth input, including those that change sign. In the positive-limit case maximizing pairs rescaled to $t=1$ yield a realizing factor and its reciprocal along a subsequence, up to simultaneous sign. The proof is [Bands, Theorems 1–3](Bands.md).

The essential step is an exact lift. Given a smooth realizing factor $w=e^{-u}$, the first $N$ curvature degrees can be matched exactly by a positive polynomial of degree $N+C$ converging rapidly to $w$. The lift can be chosen regular even when the linearized curvature equation has a kernel. The constant $C$ may depend on $w$. In the converse direction, bounded reciprocal witnesses rule out zeros of the limiting factor.

For example, a positive constant $K=c$ has limiting value $1/(1+c+1/c)$. Indeed every true factor has $\int w^{-2}=1/c$ by normalization and $\int w^2=c+2\int|\nabla w|^2$ by integration by parts. The constant factor attains both lower bounds. For $K=2+z^3$, with $z$ the height coordinate, the limit is zero. The Kazdan–Warner integral against $\nabla z$ would integrate $3z^2(1-z^2)$ against a strictly positive area density and give zero. Yet this target has a whole equator of critical points with zero Laplacian, so [Density](Density.md) puts it in the smooth closure of realizable data. This illustrates why an approximation argument alone would fail.

[Enclosures](Enclosures.md) gives a second sequence converging from above and a finite certificate of strict exclusion at any specified positive threshold. This lets one certify a bound on the limiting value before knowing its exact value.

## What can be decided at a finite level?

* [Balance](Balance.md) treats every strictly positive input. A Möbius normalization and explicit bounds reduce the problem to a fixed number of real variables, independent of the moment cutoff. The equations are uniform limits of polynomials. Boundary zeros require separate treatment.
* [Counting](Counting.md) gives finite real algebraic exclusion and counting certificates in a specified solution ball. An inclusion between two semialgebraic sets recovers the cohomology ring of the bounded solution space at sufficiently high levels, including singular fibers.
* [Generic](Generic.md) shows that the finite count certificates apply to the entire solution set on an open dense class of positive smooth inputs with the indicated input bounds. Compact analytic parameter families under uniform solution bounds have only finitely many topological types of fibers.

## Critical points and the boundary of the image

[Density](Density.md) characterizes the $C^2$ and smooth closures for strictly positive inputs. Its interpolation result also treats weaker norms for sign-changing data while preserving finitely many prescribed smooth integrals and pointwise jets. [Index](Index.md) proves existence under a sufficient index condition, with a nonlocal circular average when a critical Laplacian vanishes. It includes an explicit polynomial family. The test leaves the zero-degree case undecided.

The estimates in [Escape](Escape.md), [Negative](Negative.md) and [Bound](Bound.md) study how the projective zeros approach infinity. [Comparison on a punctured disk](Disk.md) removes the logarithmic loss for strictly negative inputs. For the constant $K=-1$ the exact order is $T_N\asymp N^{-2/3}$. Here an affine factor changing sign can solve the curvature identity exactly while failing to define a smooth metric. The reciprocal coordinates detect the difference.

## Scope

These are mathematical proofs offered for independent scrutiny. The projective criterion gives an infinite characterization. No finite stopping rule for every smooth function, general geometric classification by critical points alone, or priority claim is intended. The finite certificates require quantitative bounds in addition to moments. The results use the round conformal class with the target in its given coordinates.
