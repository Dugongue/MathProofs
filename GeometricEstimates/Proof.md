# An exact exponential-size formula for the Tammes separation

For $N\ge2$ let $\theta_N$ be the largest possible least angle between $N$ points of the unit sphere in $\mathbb R^3$. Write $T_N=2-2\cos\theta_N$ for the optimal squared chord. We give a uniform algebraic formula for every $N$. Its ingredients are determinants, signs of rational numbers and ordered real roots of univariate polynomials.

**Theorem 1.** The rule in Sections 1–4 gives $T_N$ and an attaining list of $N$ points in deterministic $2^{O(N)}$ bit operations. It uses at most $C^N$ systems for an absolute constant $C$. Each has a graph of maximum degree six, at most $7N+2$ scalar variables and a trace matrix of order at most $3^{7N+2}$. The answer is
$$
\theta_N=\arccos(1-T_N/2).
$$
The coordinates and squared chord are specified by integer polynomials and rational isolating intervals. No limiting operation on real numbers is needed to evaluate the rule.

**Theorem 2.** At every local maximum of least angular distance among distinct points, including a nonisolated local maximum, the cosine of the least angle is algebraic of degree at most $2^{6N-2}$. The same holds at every configuration carrying a nonzero nonnegative equilibrium on its shortest pairs.

For the geometry see [Musin's formulation](https://arxiv.org/abs/1604.02776), [Musin and Tarasov on fourteen points](https://arxiv.org/abs/1410.2536) and [Kusner, Kusner, Lagarias and Shlosman on balanced stresses](https://arxiv.org/abs/1611.10297). The formula does not require classification of the extremal contact graphs or rigidity of any of their realizations. Its constants are large. It gives neither a geometric classification of the optimizers nor a short numerical proof for a further individual case.

Exact computability for a given $N$ already follows from real algebraic geometry. For comparison, using the full list of $\binom N2$ constraints directly in a general $(sd)^{O(n)}$ bound with $s$ constraints, degree $d$ and $n$ variables gives $N^{O(N)}$. See [Basu's survey of critical point methods](https://arxiv.org/abs/1409.1534). Here a discretization at a fixed fraction of the separation scale gives a linear number of constraints in each of exponentially many charts. A single polynomial penalty in each chart permits an explicit trace calculation. The discretization discards no exact solutions at the optimal scale.

## 1. Rational charts of degree at most six

The chordal cap of radius $r\le2$ has area $\pi r^2$, by its height $r^2/2$. Greedily avoiding earlier caps of radius $1/\sqrt N$ and, in the other direction, taking disjoint open caps of half the least chord gives
$$
1/N\le T_N\le 16/N.
$$
Divide $[1/\sqrt N,4/\sqrt N]$ into intervals $[L,U]$ by multiplying successively by $101/100$, truncating at the last endpoint. The number of intervals is absolute. The squared endpoints are rational.

Put $m=400\lceil\sqrt N\rceil$. Use all centers $v\in m^{-1}\mathbb Z^3$ with
$$
1-1/m\le\|v\|\le1+1/m
$$
and use the closed balls of radius $1/m$ about them. They cover the sphere by rounding coordinates. Each meets the sphere by radial projection. There are $O(N)$ centers, since disjoint half-open cubes of side $1/m$ about them lie in the shell between radii $1-2/m$ and $1+2/m$.

For each interval take every **unordered** set of $N$ such centers whose pairwise distances are at least $L-2/m$. These tests involve only rational numbers and square roots. Join centers of distance at most $U+2/m$. Label the chosen centers in lexicographic order. A configuration of least chord in the interval can be assigned to one of these sets, since two points cannot share a ball. Conversely all pairs outside this graph automatically have distance greater than $U$ between their assigned points.

**Degree bound.** Choose any representative on the sphere in each ball. At a given vertex let $x$ be its representative. The neighboring representatives have distances $r$ from $x$ in
$$
[L-4/m,U+4/m]\subseteq [0.99L,1.02L].
$$
Every two distinct representatives are separated by at least $0.99L$. If there are seven neighbors, some two have azimuths at $x$ differing by at most $2\pi/7$. Give an antipode any azimuth. In coordinates with $x$ the north pole their heights and planar radii are
$$
z(r)=1-r^2/2,\qquad R(r)=r\sqrt{1-r^2/4}.
$$
If $L\le1.1$, then $r\le1.122$, so $|z'|\le1.122$ and $|R'|\le1$. The two representatives have distance at most
$$
(1.122+1)\,0.03L+2(1.02L)\sin(\pi/7)<0.99L .
$$
If $L>1.1$, their planar projections have distance at most one. Indeed the maximum for two radii in $[0,1]$ at that angle occurs at a corner by convexity in each radius, and $2\sin(\pi/7)<1$. Their height difference is at most $0.06L$, so the distance is at most $1+0.06L<0.99L$. Both cases contradict separation.

For each resulting chart use variables $x_i\in\mathbb R^3$, $t\in\mathbb R$ and a fresh real variable for each square on the right below:
$$
\begin{aligned}
\|x_i\|^2&=1,\\
m^{-2}-\|x_i-v_i\|^2&=u_i^2,\\
\|x_i-x_j\|^2-t&=w_{ij}^2 &&(ij\text{ an edge}),\\
(t-L^2)(U^2-t)&=s^2 .
\end{aligned}
\tag{1}
$$
The possible $t$ are exactly the feasible squared separation bounds in this chart. Write $z$ for the full list of $n\le 7N+2$ variables and $F(z)$ for the sum of the squares of the residuals in (1). It has degree at most four and rational coefficients. The maximum of $t$ over the union of all its real zero sets, using all charts, is $T_N$.

## 2. Matrices from a quartic penalty

For an indeterminate $e$ use
$$
h=t-F/e-e\sum_{i=1}^n(z_i^4-2z_i^2),\qquad
g_i=\frac{\partial F}{\partial z_i}-e\frac{\partial t}{\partial z_i}+4e^2(z_i^3-z_i).
\tag{2}
$$
Use the algebra over $\mathbb Q(e)$ with relations $g_i=0$. A basis consists of
$$
\mathcal B=\{z_1^{a_1}\cdots z_n^{a_n}:0\le a_i\le2\}.
$$
For each polynomial $f$ with rational function coefficients let $M_f$ denote multiplication in this basis.

Here are direct justification and construction of the matrices. For each monomial $z^a$ of degree $d$ outside $\mathcal B$ take the relation
$$
(z^a/z_i^3)\,g_i=0
$$
using the first $i$ with $a_i\ge3$. In the system for a fixed degree the square coefficient block on the nonbasis monomials of that degree has highest $e$ term $4e^2 I$. It is therefore invertible over $\mathbb Q(e)$. Solve and descend in degree. This proves spanning, and reduction through degree $2n+1$ suffices for all $M_{z_i}$.

For independence specialize to large positive $e$ and divide $g_i$ by $4e^2$. At $1/e=0$ the system has the $3^n$ simple zeros in $\{-1,0,1\}^n$. The implicit function theorem preserves these as distinct real zeros for all sufficiently large $e$. The basis evaluation matrix there is nonsingular by continuity from the tensor product of three-point Vandermonde matrices. Thus no nonzero rational function relation among the basis monomials can belong to the ideal.

For all sufficiently small positive $e$ the same multiplication tables specialize to the quotient over $\mathbb R$. Indeed the finitely many denominators, including those of the reduction blocks through degree $2n+1$, are nonzero. The commuting matrices satisfy $g_i(M_z)=0$ and the basis monomials applied to the vector of one give the standard basis. These rational identities prove independence after specialization. Spanning follows by reducing the first factor of degree $2n+1$ in any higher monomial and then reducing the remaining products by the same tables.

For any $f$ define a symmetric matrix and a univariate polynomial
$$
H(f)_{ab}=\operatorname{tr}(M_{abf})\quad(a,b\in\mathcal B),
\qquad
P_f(Y)=\operatorname{in}_e\det(YI-M_f),
\tag{3}
$$
where $\operatorname{in}_e$ means the coefficient at the lowest power of $e$ occurring in the Laurent expansion of the entire polynomial. Equivalently clear a common denominator, take the first nonzero coefficient polynomial and ignore a common nonzero rational factor. The polynomial $P_f$ is nonzero of degree at most $3^n$, possibly constant.

For small positive $e$ the signature of $H(f)$, meaning positive inertia minus negative inertia, is the sum of the signs of $f$ at the distinct real zeros of the $g_i$. To see this, the ordinary trace pairing $H(1)$ has nonzero determinant over $\mathbb Q(e)$ by the simple real specialization above. This remains true for all sufficiently small positive $e$. Over $\mathbb C$ a nonzero nilpotent would be in the radical of the trace pairing because all its multiples are nilpotent. Thus the finite algebra splits into copies of $\mathbb C$ indexed by the distinct zeros. Equivalently the commuting multiplication operators are simultaneously diagonalizable, since a repeated factor in a minimal polynomial would give a nonzero nilpotent. Over $\mathbb R$ a real zero contributes $f$ evaluated there on a one-dimensional summand. A conjugate pair contributes the form $2\operatorname{Re}(f z^2)$ on $\mathbb C$, of signature zero. This proves the trace rule.

Write $S(f)$ for the signature at sufficiently small positive $e$. It is calculated exactly by taking the signs of the lowest nonzero terms in the rational coefficients of the characteristic polynomial of $H(f)$, leaving identically zero coefficients zero. Count sign variations for this polynomial and for the substitution $Y\mapsto-Y$, ignoring zero coefficients, and subtract the second count from the first. Descartes' rule is exact here since all roots are real. Indeed after removing powers of $Y$, the sum of the two variation counts is at most the degree by inspecting consecutive nonzero terms, while the number of positive and negative roots together equals the degree.

## 3. The formula for the separation

Make a single increasing list $\alpha_1<\cdots<\alpha_b$ of all distinct real roots of $P_h$ from all charts. Take one rational $q$ in each complementary interval of the real line, including the two unbounded ones. For these rationals compute
$$
J(q)=\frac12\sum_{\text{charts}}\big(S((h-q)^2)+S(h-q)\big).
\tag{4}
$$
By the trace rule this counts the real critical points with $h>q$ for sufficiently small positive $e$, counting charts separately. The answer $T_N$ is the common endpoint at the change
$$
\boxed{\quad J(q_{\rm left})>0,\qquad J(q_{\rm right})=0.\quad}
\tag{5}
$$
Here left and right refer to the samples in the neighboring intervals. In particular there is exactly one such endpoint.

To prove the rule, consider the maximum $A(e)$ of $h$ over all charts and their entire real coordinate spaces, for $e>0$. Each maximum exists because of the negative fourth powers and $F\ge0$. At a feasible optimum in (1), $h=T_N-O(e)$ in the sense that $|h-T_N|\le Ce$ for fixed data. Thus $\liminf A(e)\ge T_N$.

Uniformly for $e$ sufficiently small, points with $h\ge c$ for a fixed real $c$ have bounded coordinates and $F=O(e)$. Indeed
$$
F\le e(t-c)+ne^2.
$$
The last residual of (1) alone gives quartic growth of $F$ in $|t|$ outside a bounded interval, independently of $s$. Thus $t$ is bounded, then $F=O(e)$, then all $x_i$ and all the added variables are bounded by their equations with bounded residuals. Every accumulating sequence of maximizers therefore has feasible limits along subsequences in a fixed chart. Since $h\le t+ne$, this gives $\limsup A(e)\le T_N$.

Maximizers are real critical points, exactly the solutions of $g_i=0$ that maximize $h$ across charts. At any zero of this system the value of $f$ is an eigenvalue of $M_f$, by evaluation. Every bounded limiting value of such eigenvalues is a root of $P_f$ by dividing the characteristic equation by its lowest power of $e$ and passing to the limit. Taking a chart occurring along a sequence of maximizers proves that $T_N$ belongs to the list. The convergence $A(e)\to T_N$ now proves (5). In particular roots contributed by infeasible charts, complex solutions or lower stationary values do not invalidate the rule.

## 4. Attaining points and bit bounds

Choose an open rational interval containing $T_N$ and no other listed root in its closure, with endpoints off the list. Impose membership of $h$ in this interval on the real critical points. For any chart, coordinate by coordinate, form the lists of real roots of $P_{z_i}$ and disjoint rational open isolating intervals with endpoints off those lists. Select a chart and then successive coordinate intervals, always retaining a positive count in the following test.

For each interval $(a,b)$ imposed on a quantity $v$ write $f=(v-a)(b-v)$. Given the resulting list $f_1,\ldots,f_r$, the number satisfying all interval tests for sufficiently small positive $e$ is
$$
2^{-r}\sum_{I\subseteq\{1,\ldots,r\}}
S\left(\prod_{i\in I} f_i\right).
\tag{6}
$$
No endpoint can be hit for arbitrarily small positive $e$, by the limiting eigenvalue property. Thus (6) follows by expanding the product of the indicators $(1+\operatorname{sign} f_i)/2$.

A chart passing the first test exists by convergence of the maximum and finiteness of the charts. A next coordinate interval always exists. In fact the $h$ test bounds the coordinates uniformly and every accumulating coordinate is on the corresponding root list. Positivity at arbitrarily small $e$ implies eventual positivity by (6). Once all intervals are chosen, take the unique root in each. The resulting vector is an accumulation point of the selected real critical points by boundedness. It has $F=0$, with limiting $h=T_N$ and $t\ge T_N$, hence $t=T_N$. Its first $3N$ coordinates, ordering the vector with the points first, give the promised packing.

**Size.** All chart data use $O(\log(N+1))$ bits per coefficient, since the number of scale intervals is absolute. Enumerating centers in a bounding cube and considering all subsets of the shell list costs $2^{O(N)}$ bit operations. Within a chart there are only
$$
\binom{3n+1}{n}
$$
monomials of degree through $2n+1$. The degree-by-degree reduction can be done in one triangular block system of that size with entries of degree at most two in $e$. Clearing denominators and taking minors gives one common denominator and numerator degrees and coefficient bit lengths bounded by $2^{O(N)}$. For example, a determinant of order $D$ with entries of degree $d$ and integer coefficient bit length $B$ in a fixed number of variables has degree at most $Dd$ and coefficient bit length $O(D(B+\log(D+1)+\log(d+1)))$ by the determinant expansion. Such determinants are computable in time polynomial in these bounds and $D$, for instance by integer grid evaluation, exact elimination and interpolation.

The products needed for (3), (4) and (6) use $O(n)$ factors of bounded degree in the original variables, including the two basis monomials whose combined degree is at most $4n$. Evaluate by matrix operations keeping common denominator powers. There are at most $2^{O(N)}$ terms even upon expanding the products in the original variables by total degree. Degrees and coefficient bit lengths stay within $2^{O(N)}$ by the common denominators and the bound for products of integer polynomials. The characteristic determinants add a fixed number of determinant stages in at most two indeterminates. The number of subsets in (6) is at most $2^{n+1}$. Each new coordinate requires trying at most $3^n$ intervals, without a search through tuples of roots.

Finally the product of the univariate polynomials defining any of the combined lists has degree and coefficient bit length $2^{O(N)}$. Square-free reduction and real root isolation, including rational separators, cost polynomial time in these quantities by standard univariate algorithms, for example [Sagraloff on root isolation](https://arxiv.org/abs/1011.0344). The resulting rational samples and interval endpoints thus still have bit length $2^{O(N)}$. This proves the bit bound and Theorem 1. $\square$

## 5. A smaller degree bound from forces

Consider a local minimum of the largest pairwise inner product $c$ for distinct points. The antipodal two-point case is immediate. Otherwise the origin lies in the convex hull of the tangent gradients of the pairs attaining $c$. Indeed strict separation would give a tangent velocity decreasing all the active products, and the other pairs have a strict gap. Thus there are nonnegative weights $w_{ij}$ on these pairs adding to one for which the weighted tangent gradient vanishes. This is the nonnegative equilibrium in Theorem 2.

Among such equilibria take one of smallest support, involving $v$ vertices and $m$ edges. The gradients on this support are affinely independent, as a dependence would allow movement of the weights until one vanishes. They lie in the tangent space of dimension $2v$ on the supported vertices and annihilate the three simultaneous infinitesimal rotations. The rotations are independent since an active pair is nonparallel. Consequently $m\le 2v-2$.

Over $\mathbb C$ consider the following equations for that abstract support, using the bilinear dot product and an extra variable $b_i$ per vertex:
$$
\begin{aligned}
x_i\cdot x_i&=1,& x_i\cdot x_j&=c &&(ij\text{ an edge}),\\
\sum_{j:ij\text{ an edge}} w_{ij}x_j&=b_i x_i,&
\sum_{ij\text{ an edge}}w_{ij}&=1 .
\end{aligned}
\tag{7}
$$
The last sum counts each edge once and $w_{ij}=w_{ji}$ is one variable. These equations hold at the given configuration since vanishing tangential force means the vector sum is radial.

The value $c$ is constant on every irreducible component, regardless of its dimension. In the function field of a component take any derivation $\partial$ over $\mathbb C$. Differentiating the contact equations and then weighting gives
$$
\partial c=\sum_i\left(\sum_j w_{ij}x_j\right)\cdot\partial x_i
=\sum_i b_i x_i\cdot\partial x_i=0 .
$$
A transcendental $c$ over $\mathbb C$ could be included in a transcendence basis and the derivative with respect to it extended across the finite separable field extension. Hence $c$ belongs to the constant field.

There are at most $2^{4v+m}$ components. Indeed start with affine space, intersect with the linear equation and then the $4v+m$ quadrics. At each step a component contained in the new equation is kept, and otherwise the sum of the degrees of the resulting components is at most twice its degree by projective Bézout applied to its closure. Degree bounds component count. As the equations have rational coefficients, the finite set of $c$ values is preserved by every automorphism of $\mathbb C$ over $\mathbb Q$. A transcendental number has infinite orbit by change of transcendence basis, and all conjugates of an algebraic number occur in its orbit. Thus its degree is at most $2^{4v+m}\le2^{6N-2}$. This proves Theorem 2. $\square$

## 6. Fixed higher dimensions

For every fixed $d\ge2$ the bit bound $2^{O_d(N)}$ for the optimal squared chord and attaining coordinates extends to $S^d\subset\mathbb R^{d+1}$. Here is the change in the covering argument. Let $l=\lceil N^{1/d}\rceil$. In the unit sphere take the graph of the positive last coordinate over the cube $[0,1/(2d)]^d$. A grid with $l$ choices per coordinate gives at least $N$ points separated by $1/(2dl)$. Conversely balls of radius $r/2$ about points separated by $r$ have disjoint interiors and lie in the shell between radii $1-r/2$ and $1+r/2$. Comparing volumes for $0<r\le2$ gives
$$
N(r/2)^{d+1}\le (d+1)2^d r .
$$
Thus a single interval $[c_d/l,C_d/l]$ with fixed positive rational endpoints after multiplication by $l$ suffices.

Use mesh $1/(A_dl)$ with $A_d$ a sufficiently large integer and neighborhood radius $(d+1)/(A_dl)$, so that twice the radius is less than the lower endpoint. Keep all centers within this radius of the sphere. The shell argument with mesh cubes counts $O_d(l^d)=O_d(N)$ centers. Join centers at distances up to the upper endpoint plus twice the neighborhood radius. Each neighborhood in this graph contains only $O_d(1)$ mesh points by the coordinate bounds. Thus the analogue of (1) has $O_d(N)$ variables and quadratic equations. Sections 2–4 apply without any other change.
