# Computing every polynomial relation among projective path periods in degree one

**Conditional written theorem.** Let $k=\overline{\mathbb Q}\subset\mathbb C$. For a finite list of smooth connected projective $k$-varieties $X_i$ with finite marked sets $S_i$, take the full comparison matrices of $H^1(X_i,S_i)$ in algebraic de Rham and rational Betti bases. Include $\tau=2\pi i$. The following data can also be included.

* Entries of $H^1(X,Y)$ comparison matrices for smooth projective $X$ and smooth closed $Y$, of arbitrary codimension and possibly disconnected.
* Complex logarithms of algebraic numbers with specified paths and ordinary odd zeta values at integers at least three.
* Real and imaginary parts of any of these numbers.

One can compute generators of the entire polynomial relation ideal over $k$. In particular this decides equality and algebraicity of rational expressions and computes the transcendence degree of any sublist. The input uses equations over embedded number fields, algebraic Čech–de Rham cocycles and semialgebraic cycles or paths defined over real algebraic numbers. Bases can instead be constructed. No precision bound for recognizing zero is required.

Assume the [period orbit theorem](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Monodromy-and-algebraic-relations-among-periods-December-11-2026/build/main.tex#L3210-L3224), [Mumford–Tate comparisons](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-Mumford-Tate-conjecture-for-abelian-varieties-December-11-2026/build/main.tex#L164-L171) for abelian varieties and the indicated sums of 1-motives, and the [odd zeta manuscript](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/build/main.tex) including its mixed Tate realization and density results, from OpenAI's December 12 release. The general comparisons and orbit theorem exceed the [listed comparator scope](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/docs/382.md).

## The formula

For the full finite-marked matrices, $\tau$, the logarithms and $s$ distinct odd zeta values, the answer for the transcendence degree is
$$
\dim G+2\dim B+r+s .
$$

Here $G$ is the Mumford–Tate group on the sum of the absolute degree-one cohomologies and the Tate line, and $r$ is the multiplicative rank of the logarithm arguments modulo torsion. To define $B$, choose a base mark $o_i$ whenever $S_i$ is nonempty. Form one product $A$ with one copy of $\operatorname{Alb}(X_i)$ for each other mark $x\in S_i$. In that copy take the image of $x-o_i$ under the Albanese map. The resulting **single** point $P\in A(k)$ defines
$$
B=\overline{\mathbb ZP}^{\,\mathrm{Zar},0},
$$
the identity component of the Zariski closure. Thus maps between factors and relations involving several endpoints are accounted for simultaneously.

More precisely the field contributed by all path rows over the absolute field is a purely transcendental extension of degree $2\dim B$, with an effective change of generators. This includes the lifts of de Rham classes outside the holomorphic subspace. Their endpoint corrections matter for computing the ideal.

## Reduction to one path

For a smooth closed $Y$, choose one algebraic point on each component to form $S$. The map $H^1(X,Y)\to H^1(X,S)$ is injective by the pair sequences, because $H^0(Y)\to H^0(S)$ is an isomorphism. Dually every rational relative homology class for $Y$ lifts to one for $S$. Thus the requested comparisons are obtained by restriction and linear combinations. Disconnected ambient varieties can be treated componentwise.

All absolute and relative Betti maps are computable by semialgebraic triangulation and rational chain operations. In de Rham cohomology use the cone of restriction shifted by $-1$. Absolute bases and maps are computed as in [Computing abelian period ideals](../ComputingAbelianPeriodIdeals/README.md) using top cup pairings on smooth projectives. In degree one the relative bases can then be obtained by lifting a basis of the absolute kernel of restriction and adjoining the boundary of a basis of the cokernel in degree zero. Required primitives are found by enumeration on common affine refinements. Coordinates in a known basis follow by searching for algebraic coefficients and a cochain certifying equality modulo coboundaries. These searches terminate by exactness.

For finite marks a homology basis consists of absolute cycles and paths from $o_i$ to each other mark. On each path restrict cohomology to its two endpoints. Choose a map $f_i:X_i\to A_i$ to an abelian variety sending $o_i$ to zero and inducing an isomorphism in absolute degree one. Such a map exists by the [Albanese property on holomorphic one-forms](https://smf.emath.fr/system/files/2017-08/smf_bull_145_449-468.pdf#page=13) and complex conjugation. The Albanese variety and map exist over $k$. One can simply enumerate projective abelian varieties with group laws and maps over $k$ and test the rational Betti isomorphism. Any success differs from the Albanese map by an isogeny and gives the same dimension in the formula. For an empty marked set use an auxiliary base point.

Use the product $A$ above with the computed factors and take the product path $\gamma$ from $0$ to $P$, synchronizing all the parameter intervals. For an endpoint with nonzero image the pullback from the corresponding factor is an isomorphism on two-point relative cohomology by the pair sequences. If the image is zero, every absolute class pulls back from the factor, the pushed path is closed and only an algebraic boundary correction remains. Thus, up to absolute periods and algebraic constants, all path rows reduce to a single row of lifts of a basis of $H^1_{\rm dR}(A)$ evaluated on $\gamma$. Conversely these values are obtained from the original rows by pullback. When $P=0$ the path is closed and the argument stops here.

## Extracting the free coordinates

Compute $B$ by the endomorphism and Kummer algorithm of [Abelian logarithms and real orbit closures](../AbelianLogarithmsAndRealOrbitClosures/README.md). It determines the connected subgroup before any real-place step and works over any embedded number field. In brief, finite torsion actions and Faltings's theorem bound the dimension of the rational endomorphism algebra over a field of definition from above while enumeration bounds it from below. Joint finite division fields of the images of $P$ then bound their space of rational relations modulo torsion from above by the Kummer equations. Enumeration supplies the matching lower bound. The connected common kernel of the resulting endomorphisms is $B$ by Poincaré reducibility.

Find $m>0$ with $Q=mP\in B$ by search. If $B$ is zero take $Q=0$. Otherwise $\mathbb ZQ$ is Zariski dense in $B$ since multiplication by $m$ maps the closure of $\mathbb ZP$ onto $B$. Write $j:B\hookrightarrow A$. In the positive-dimensional case choose a semialgebraic path $\delta$ on $B$ from zero to $Q$. In the zero-dimensional case use the constant path. Compute the absolute class of the closed chain
$$
c=[m]\circ\gamma-j\circ\delta
$$
in $H_1(A,\mathbb Q)$, with subtraction of chains.

Let $u$ be a relative lift at $\{0,P\}$ of an absolute de Rham class $\omega$ of $A$. Choose a lift $v$ of $\omega$ at $\{0,Q\}$, using the absolute class itself if $Q=0$. Then
$$
[m]^*v-mu=b\,\partial
$$
for a computable $b\in k$, since multiplication acts by $m$ on absolute degree one. The endpoint boundary class $\partial$ is normalized to integrate to $1$ along $\gamma$. Consequently
$$
m\int_\gamma u=\int_c\omega+\int_\delta j^*v-b .
$$
If $Q=0$ the middle path integral is zero. Otherwise choose lifts $w_1,\ldots,w_{2\dim B}$ of an absolute de Rham basis on $B$ relative to $\{0,Q\}$. Resolve $j^*v$ in these lifts and the normalized boundary class on $B$. The resulting expression in $z_\ell=\int_\delta w_\ell$ has computable algebraic coefficients and algebraic constant term.

The coefficient matrix of the $z_\ell$ has full column rank because restriction $H^1(A)\to H^1(B)$ is surjective. This follows dually from the injection on rational homology. Hence the field over the absolute periods generated by the original path entries is exactly the field generated by the $z_\ell$. This identity keeps track both of the cycle $c$ and of the boundary terms. Replacing a path by its multiple on the Lie algebra alone would lose these corrections.

By the translation argument in [Abelian logarithms and real orbit closures](../AbelianLogarithmsAndRealOrbitClosures/README.md), the full $2\dim B$ entries $z_\ell$ are algebraically independent over all absolute abelian periods, logarithms of algebraic numbers and multiple zeta values. Indeed the joint group contains translations by $H_1(B,\mathbb C)$ fixing those other data, and the absolute matrix on $B$ is invertible. This proves the asserted freeness.

## Producing the ideal

Use [Computing abelian period ideals](../ComputingAbelianPeriodIdeals/README.md) on the product of the $A_i$. Its connected stabilizer test computes the absolute ideal and dimension. When some factor has positive dimension, the Tate entry $\tau$ is recovered by a polarization. Explicitly, on a factor of dimension $g$ compute a rational two-cycle pairing nontrivially with the Betti hyperplane class. Express the algebraic hyperplane class in the exterior square of degree one. Its integral on that cycle is a computable quadratic expression in periods and equals $\tau$ times the known nonzero Betti pairing. When every factor is trivial, $\tau$ is a single transcendental parameter and $\dim G=1$.

Compute the logarithm rank and choose independent arguments by factoring principal ideals and using the unit group of a common number field. For each dependent argument take a positive power making its relation to the independent arguments exact, absorbing any root of unity. The same linear combination of path logarithms then differs from zero by an integer multiple of $\tau$. The integer is the winding number of the product of the specified paths raised to the corresponding signed powers. It is computed on $H_1(\mathbb C^\times,\mathbb Z)$ by triangulation.

By [Mixed period disjointness](../MixedPeriodDisjointness/README.md) the chosen logarithms and odd zeta values are independent over the absolute field. Adjoin them and the $z_\ell$ as free variables to the absolute coordinate ring. This proves the formula. All requested entries are explicit functions of these generators, so imposing their graphs and eliminating the generators gives the full ideal. For rational expressions test denominators and invert the nonzero ones before elimination. For real and imaginary parts first include conjugate varieties, cocycles, cycles and paths in the same input list. Conjugation commutes with integration of these data and the elementary linear combinations then give the required coordinates. This last operation can introduce additional dependencies, which the joint computation retains.
