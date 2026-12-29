# Exponential-algebraic closedness with a curve in the torus

Use $\exp z=(e^{z_1},\ldots,e^{z_n})$ and $\mathbb T=(\mathbf C^\times)^n$. Call a subvariety of $\mathbf C^n$ additively free if no nonzero integral linear form is constant on it. Call a subvariety of $\mathbb T$ multiplicatively free if no nontrivial character is constant on it.

**Theorem.** Let $n\ge2$, let $X\subset\mathbf C^n$ be an irreducible additively free hypersurface and $W\subset\mathbb T$ an irreducible multiplicatively free curve. For any nonempty Zariski open $O\subset X\times W$,
$$
 \#\{z\colon\|z\|\le R,\ (z,\exp z)\in O\}\asymp_{X,W,O} R^{n-1}
 \qquad (R\longrightarrow\infty).
 \tag{1}
$$
The lower bound holds for transverse intersections in the smooth locus. In particular one can impose any fixed proper algebraic exclusions on the **pair** of coordinates.

**Consequence for [ProofAtlas 269](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json).** If an irreducible free rotund variety $V\subset\mathbf C^n\times\mathbb T$ has multiplicative projection of dimension one, the graph of exp meets it Zariski densely. Indeed $\dim V\ge n$ by rotundity. If the additive projection is dominant use [Aslanyan, Kirby and Mantova, the torus case](https://arxiv.org/abs/2105.12679). Otherwise the closure is the product of its projection closures by dimension, and (1) applies. In dimension one the dominant case suffices. This result leaves open the general case with higher-dimensional multiplicative projection.

For the formulation and the linear product theorem see [Gallinaro, *Exponential sums equations and tropical geometry*](https://link.springer.com/article/10.1007/s00029-023-00853-y). Here $X$ can be nonlinear. The main issue is the direction in which a local branch of $X$ moves relative to the imaginary period lattice. A branch escaping to large real parts can be met near a puncture of $W$. For bounded real parts, we use level curves of harmonic functions and preserve a small contour under perturbation. A rational normal direction needs an extra argument when all the desired limiting values on $W$ are themselves punctures.

## 1. Preparations

Write $X=V(P)$ for an irreducible polynomial of degree $d$, with highest homogeneous part $P_d$. Work on a smooth open of the complete normalization $C$ of $W$, with coordinate functions $w_j$. Omit a finite set so the resulting map is an isomorphism onto an open of the smooth locus in $W$. The vectors
$$
 c_y=(\operatorname{ord}_y w_1,\ldots,\operatorname{ord}_y w_n)
$$
at the omitted points sum to zero and span $\mathbf R^n$. Indeed a nontrivial integral relation annihilating all of them would give a constant monomial on $C$. Near any such point we can write, with local parameter $s=e^\tau$,
$$
 \log w=c_y\tau+L(e^\tau),
 \tag{2}
$$
where $L$ is holomorphic at zero. On a regular disc in $C$ use a single branch $L=\log w$. Any unimodular integral linear change of the additive coordinates, accompanied by its monomial change on the torus, preserves all assertions up to constants in the bounds.

To ensure membership in $O$ it suffices also to require
$$
 Q(z,w)=\sum_j B_j(z) f_j(w)\ne0,
 \tag{3}
$$
with a fixed nonzero regular function on $X\times W$. Take the $f_j$ linearly independent over $\mathbf C$. At each puncture we may use a different basis of their span so the orders there are distinct, by elimination of successive leading coefficients. Discard zero coefficients in each expression.

## 2. A family of local graphs

By spanning, select a puncture in whose direction $P_d$ has nonzero directional derivative as a polynomial. By an integral change arrange that its vector is $m e_n$, $m>0$. Write $z=(z',z_n)$. At generic $\xi=i u$, $u\in\mathbf R^{n-1}$, the equation $P_d(\xi,b)=0$ has finite roots in $b$ and is nonconstant in $b$. On a complex polydisc about such $\xi$ there are local graphs on $X$,
$$
 z'=R\xi,\qquad z_n=H_R(R\xi)= R\,b(t,\xi),\qquad t=R^{-1/h},
 \tag{4}
$$
for some positive integer $h$ and holomorphic $b$ up to $t=0$. Here $R$ is positive real, and the limiting values $b(0,\xi)$ include every root just specified, even for repeated factors of $P_d$.

We give details of the uniformity in the directions. This is the parameter version of the root extraction in [the GLn Newton–Puiseux argument, theorem newton](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/ZilberPink/SiegelEffective/PointCount/NewtonPuiseux.lean#L128). Consider
$$
 s^d P(\xi/s,Y/s)
$$
as a polynomial in $Y$. Its discriminant and leading coefficient are nonzero as polynomials by separability. Choose the center avoiding the zeros of the first nonzero $s$-coefficients of each, and also avoiding degree drop of $P_d(\xi,Y)$. Such choices exist on the imaginary slice by polynomial uniqueness. Over a sufficiently small punctured $s$-disc times a smaller polydisc in $\xi$, the roots form an unbranched finite cover. Passing to $s=t^h$ kills the monodromy. The roots near any selected finite limiting root stay bounded by the argument principle on a small separating circle. Removable singularities give the asserted holomorphic graphs, smooth at $t\ne0$.

We shrink and recenter on the imaginary slice whenever needed. Each nonzero coefficient $B_j$ of (3) in every chosen basis restricts on (4) to a power of $t$ times a holomorphic unit after such a choice. Indeed it is meromorphic with at most a pole in $t$, and cannot vanish identically on an open graph of the irreducible hypersurface. Its first nonzero coefficient does not vanish identically on the imaginary slice. We have two useful consequences.

* If $w$ tends to a puncture with $|s|\le\exp(-R^\delta)$ in its local parameter for some $\delta>0$, then (3) holds for all large $R$. The unique lowest order term in that basis dominates all powers of $R$.
* At ordinary $w$, after dividing (3) by its lowest power of $t$ it has a limit $Q_0(\xi,w)$ which at each chosen $\xi$ is a nonzero meromorphic function of $w$ on $C$. This follows by linear independence.

All convergence and derivative estimates below can be taken uniform on a smaller closed polydisc. In particular the derivative of $H_R$ at $iRu$ tends to $D_\xi b(0,iu)$ and its second derivatives are $O(R^{-1})$.

## 3. Unbounded displacement in a real direction

Write
$$
 D_R(u)=\Re H_R(iRu),\qquad J_R(u)=\Im H_R(iRu),\qquad
 v_R(u)=(Ru,J_R(u)).
$$
We seek points of the form $z=2\pi i k+\log w$ with $k\in\mathbf Z^n$. We shall produce $\gg R^{n-1}$ distinct points with $\|z\|\ll R$ for every large $R$. Constants can be absorbed by rescaling $R$ in (1).

If a generic root $b(0,iu)$ has nonzero real part, take it with negative real part by replacing $(u,b)$ by $(-u,-b)$ if necessary, using homogeneity. Thus $-D_R(u)\asymp R$. Take $u$ in a fixed small real box on which this holds.

For every $k$ with $2\pi k=v_R(u)+O(1)$ insert (2) at the selected puncture into $z_n-H_R(z')$. On a disc in $\tau$ of radius $\epsilon |D_R|$ about $D_R/m$, with small fixed $\epsilon>0$, the result is
$$
 -D_R+m\tau+O(1)
$$
since $z'=iRu+O(1)$. Rouché's theorem gives a single simple root. This supplies a transverse intersection, and (3) holds by exponential decay. The projection to $k'$ already supplies $\gg R^{n-1}$ choices, and distinct $k'$ give distinct solutions since the same point of the normalized open has the same $s$ and first $n-1$ logarithms in (2).

Otherwise take a branch with $b(0,iu)$ purely imaginary on an open box. Its limiting normal
$$
 a(u)=(-D_\xi b(0,iu),1)
$$
is real, by differentiating on the imaginary slice. If $D_R$ has a growing term, take its first such term, so on a smaller box it has fixed sign and magnitude comparable with $R^\gamma$ for some $0<\gamma<1$. There is a puncture vector $c$ for which $a\cdot c$ is nonzero with the opposite sign, by spanning and the zero sum. On a smaller box the choice works uniformly.

Again take $2\pi k=v_R(u)+O(1)$. Insert (2) for this $c$ and take the disc of radius $\epsilon|D_R|$ about $D_R/(a\cdot c)$, keeping $\Re\tau\le-\epsilon |D_R|$. Now
$$
 z_n-H_R(z')=-D_R+(a\cdot c)\tau+o(|D_R|).
$$
Indeed $z'-iRu=O(|D_R|)$ and the quadratic remainder is $O(|D_R|^2/R)$. The same simple-root argument applies.

For the count let $\pi$ denote real linear projection modulo $\mathbf R c$. The maps $u\mapsto \pi v_R(u)/R$ converge in $C^1$ to a local diffeomorphism because its tangent hyperplane before projection has normal $a$. On a small box they are uniformly bi-Lipschitz, by keeping their derivatives close to one invertible linear map. Take a grid there of spacing $C_0/R$ and round $v_R/(2\pi)$ to the nearest lattice points. For a large fixed $C_0$ the projections of the rounded points are distinct. Equal solutions could only differ by a logarithm period in the direction of $c$ by (2), proving the count.

## 4. Bounded real displacement

It remains to treat branches with bounded $D_R$. We take the box so that every growing coefficient in its real part vanishes identically. If any failed to vanish identically we could have used Section 3. Then $D_R(u)$ converges to a real analytic function $D(u)$.

Fix a center $u_0$ and abbreviate $a=a(u_0)$. On the open curve the real harmonic function
$$
 w\longmapsto a\cdot\log|w|
$$
takes arbitrarily large values of both signs by (2) and the spanning and zero sum conditions. Its level at $D(u_0)$ contains a regular point $w_0$ avoiding the finitely many zeros and poles of $Q_0(iu_0,\cdot)$. Indeed removing those points and the zeros of the nonzero meromorphic differential $\sum a_j\,dw_j/w_j$ leaves the curve connected. Use a small disc there with a fixed branch $L=\log w$. The function
$$
 a\cdot(L(w)-L(w_0))
$$
has a single simple zero inside a sufficiently small circle and none on it. Shrink the disc so (3) will hold uniformly for directions near $iu_0$ at large $R$.

For $k$ with $d_k=2\pi k-v_R(u)$ bounded and $u$ near $u_0$, the equation on the disc becomes
$$
 z_n-H_R(z')=a(u)\cdot(L(w)+i d_k)-D_R(u)+o(1).
 \tag{5}
$$
Consequently it suffices to arrange
$$
 |a(u)\cdot(d_k+\Im L(w_0))|<\eta
 \tag{6}
$$
for some sufficiently small fixed $\eta>0$. This preserves the nonvanishing contour and the one simple zero by Rouché's theorem.

If some value $a(u_0)$ is not proportional to a rational vector, then $a\cdot\mathbf Z^n$ is dense in $\mathbf R$. First round $v_R/(2\pi)$ and then adjust by an element of a **fixed finite set** of integral shifts. Such a set suffices for (6) by taking a finite net on the compact interval of possible initial errors at $a$. It still suffices for $u$ in a sufficiently small box by continuity. Thus $d_k$ stays bounded. Taking a grid of spacing $C_0/R$ as before gives $\gg R^{n-1}$ distinct choices of $k$ since the first $n-1$ entries before rounding are $Ru/(2\pi)$. Distinct $k$ give distinct solutions on the single logarithm disc.

If all the normals on the box are rational directions, they are constant by continuity and their last coordinate one. The equation $b(0,\xi)$ is then linear, with no constant term by homogeneity. More explicitly, scaling the argument near a given direction scales its selected root by the same factor since the distinct roots there remain separated. Hence the leading cone contains a rational hyperplane. By a unimodular change make it $z_n=0$. Reapply Section 2 to its zero root at generic imaginary directions. This root exists since the new top form is divisible by $z_n$. From here on there is no need to align a coordinate with a puncture. If $D_R$ grows use the second part of Section 3. Otherwise $a=e_n$ and (5)–(6) apply.

Suppose first that $J_R$ has a growing term. Its leading term is $R^\gamma j(u)$ for $0<\gamma<1$, with $j$ nonzero on a smaller box. Here $j$ is locally homogeneous of degree $\gamma$. Indeed for real $\lambda$ near one,
$$
 R b(R^{-1/h},\lambda \xi)=
 \lambda R b((\lambda R)^{-1/h},\xi)
$$
by continuation in $\lambda$ of the same simple root at positive $R^{-1/h}$. Compare powers of $R$. Some partial derivative of $j$ is therefore nonzero. Shrink the box so the corresponding derivative of $J_R$ has fixed sign and magnitude comparable with $R^\gamma$, and use the contour constructed at a center in this box.

Take the grid $u=2\pi k'/R$. Along lines in that coordinate direction the phase $J_R$ covers $\gg R^\gamma$ periods, with consecutive increments of magnitude comparable with $R^{\gamma-1}$. In each full period $\gg R^{1-\gamma}$ grid points admit $k_n$ satisfying (6), by the upper bound on the increment. Thus $\gg R^{n-1}$ grid points work, with $d_k$ bounded. This proves the same count.

## 5. A rational hyperplane with a bounded complex displacement

The last case is
$$
 H_R(R\xi)=B(t,\xi)
$$
holomorphic up to $t=0$ after the previous coordinate choice. Indeed any nonzero coefficient of a negative power of $t$ would have a nonzero real or imaginary part on a smaller imaginary box. For fixed small positive $t$ the graph function is nonconstant in $\xi$ since $X$ is additively free.

Use the finite nonconstant map $w_n:C\to\mathbf P^1$. Solve
$$
 w_n=\exp B(t,\xi)
 \tag{7}
$$
near $t=0$ and a generic direction. If the limiting right hand side varies, take an ordinary value avoiding the images of all omitted points and branch points. This gives a holomorphic inverse branch.

If the limiting value is constant $a_0$, the right side minus $a_0$ is a positive power of $t$ times a holomorphic unit after recentering, by nonconstancy. At a preimage of $a_0$ take a local parameter $s$ with $w_n-a_0=s^e$. A further power substitution in $t$ gives a branch $w(t,\xi)$ of (7) even when the preimage is a puncture. Use the new $t$ and $h$ in (4). In either case $w$ lies on the chosen open for $t\ne0$ small. Each $w_j$ is a power of $t$ times a holomorphic unit.

On this branch (3) cannot vanish identically. For fixed small positive $t$ the graph over $X$ of $\exp z_n$ on the open patch is Zariski dense in $X\times\mathbf C^\times$. To see this, a polynomial relation with coefficients regular on $X$ would restrict to an algebraic curve on which $z_n$ varies and at least one coefficient does not vanish identically. Take a general affine line in the $z'$ coordinates through a regular point where the graph function has nonzero differential and the chosen coefficient is nonzero, and lift its germ to $X$. On the compact normalization of the resulting curve, $z_n$ has a pole, where its exponential has an essential singularity. This contradicts an algebraic relation by the local Puiseux expansion for algebraic functions. Since the map from $X\times W$ to $X\times\mathbf C^\times$ using $w_n$ is generically finite, the image of the zero set of (3) has closure of smaller dimension. It cannot contain that graph. Thus after recentering, (3) on our branch is a power of $t$ times a unit, by its meromorphic expansion.

It remains to impose the first $n-1$ exponential equations. Write
$$
 \log w'(t,\xi)=A\log t+L(t,\xi)
$$
with $A$ an integer vector and $L$ holomorphic and bounded on a smaller polydisc. For each $2\pi k'/R$ in a smaller real box solve
$$
 z'=2\pi i k'+A\log t+L(t,z'/R).
$$
The right hand side is a contraction in a fixed-radius ball about $2\pi i k'+A\log t$, with radius larger than the bound for $L$ and derivative $O(1/R)$. This gives $\gg R^{n-1}$ distinct solutions, since each determines its $k'$ under the chosen logarithms. The contraction gives an invertible derivative for the equations after (7), and $w_n$ is unramified at the chosen points for $t\ne0$ small. Thus these intersections too are transverse. This completes the lower bound.

## 6. Counting imaginary boxes

We give the upper bound to identify the order in (1). First, the intersection is discrete. Otherwise on some ordinary open of the normalization one has $P(\log w)=0$ for a branch of the logarithm, by local invertibility of exp and the identity theorem. Continuation about the punctures would give all translates by the lattice generated by the $2\pi i c_y$, a Zariski dense set. This contradicts $P\ne0$.

There is a uniform bound on the number of solutions with imaginary parts in any given unit box, without restricting real parts. Indeed this is a definable family in the o-minimal structure $\mathbf R_{\mathrm{an},\exp}$ by subtracting the imaginary offsets, using their sines and cosines as extra parameters and restricted trigonometric functions on the resulting bounded intervals. Apply uniform finiteness for discrete fibres by cell decomposition. For o-minimality see [van den Dries, Macintyre and Marker, Corollary 5.13](https://www.math.ens.psl.eu/~zchatzid/papiers/o-min-21/DMM.pdf#page=23).


More precisely one may bound the number of isolated points in each fibre of the enlarged parameter family. Those isolated points form a definable subfamily and have finite fibres.

The real parts of the logarithms of $W$ lie in the union of a bounded region and finitely many bounded-width tubes about the real lines $\mathbf R c_y$, by compactness and (2). For each tube make an integral unimodular change taking its line to the last coordinate axis. Thus it suffices, also for the bounded region, to prove the following estimate in these coordinates.

**Box estimate.** Put $r=n-1$ and fix $C>0$. The number of unit imaginary boxes with integral corners meeting
$$
 P(z',z_n)=0,\qquad \|\Re z'\|\le C,\qquad
 \|\Im z'\|\le R,\qquad |z_n|\le R
 \tag{8}
$$
is $O_{P,C}(R^r)$.

First, for a nonzero polynomial $B$ in $r$ variables the number of $m'\in\mathbf Z^r$, $\|m'\|\le R+\sqrt r$, with $i m'$ at distance at most a fixed constant from $V(B)$ is $O(R^{r-1})$. For $r=1$ this is immediate. For $r>1$ use Euclidean $(2r-2)$-volume on the smooth part of the reduced hypersurface. The volume in any fixed-width strip about the imaginary slice with imaginary coordinates $O(R)$ is $O_B(R^{r-1})$, allowing dependence on the width. Indeed by the complex tangent plane volume formula it is the sum of the projected volumes with multiplicities over coordinate complex $(r-1)$-planes. This identity follows by expanding the $(r-1)$st exterior power of the standard Kähler form. Each projection has multiplicity at most $\deg B$ almost everywhere by the one-variable root bound.

Every unit ball centered at a zero contains at least a fixed positive amount of that volume. To see uniformity, translate the zero to the origin and normalize the coefficients to have Euclidean norm one. For each polynomial in this compact family, take a complex line through zero on which it is nonzero as a polynomial, and a small circle on the line centered at zero and avoiding all roots. Rouché's theorem gives a root inside every sufficiently small parallel translate of the circle even for all nearby polynomials in the family. The orthogonal projection therefore contains a fixed open disc in the complementary plane, using circles inside the unit ball. The singular part of the reduced hypersurface has projected measure zero. A finite subcover gives the uniform lower bound. Selecting such balls at zeros near our $i m'$ gives bounded overlap by lattice spacing, proving the assertion.

If $P$ is independent of $z_n$, this assertion and the $O(R)$ choices in the last coordinate finish (8). Otherwise choose $B$ divisible by the leading coefficient and discriminant of $P$ in $z_n$. Over the rational function field in $z'$ the roots $H$ and their first derivatives are algebraic by implicit differentiation. Choose nonzero polynomial equations over $\mathbf C[z']$ for all these quantities and include as factors of $B$ all the nonzero coefficient polynomials in these equations. The equations hold for every corresponding local branch by continuation, or by taking products over conjugates.

Take a fixed ball about each $i m'$ of radius $A>C+\sqrt r+1$. Discard the $O(R^{r-1})$ choices for which a zero of $B$ lies within $2A$, at a total cost $O(R^r)$ in the count. On each remaining ball the roots are holomorphic graphs. Moreover each coefficient used above has modulus comparable with its value at the center throughout the ball. Restrict to any complex line through the center and factor the polynomial there, using the absence of roots within $2A$.

For each graph $H$, the modulus of $H$ and that of each derivative $\partial_j H$ consequently vary by at most a bounded factor, unless identically zero. To prove this, remove any factor which is a power of the indeterminate in its polynomial equation. A branch not identically zero satisfies the remaining equation throughout the ball, so never vanishes. At each root a term of largest modulus has another term of comparable modulus since their sum with the other terms is zero. Thus the modulus of the root lies in a union of boundedly many intervals of bounded multiplicative ratio, obtained by equating the moduli of pairs of terms with coefficients at the center up to bounded factors. The continuous image of the ball stays in one connected component of this union. The ratio bound on that component is still uniform.

## 7. Summing the variations

Only graphs with $|H|\le R$ somewhere in the ball need to be counted, and on each such graph $|H|\le C_1 R$ throughout the ball for a uniform $C_1$. By the derivative bound the number of possible last imaginary intervals on this graph over the given first box is
$$
 \ll 1+\sum_{j=1}^r |\partial_j H(i m')|.
$$
The constant terms sum to $O(R^r)$. By the same comparability, the sum for a fixed derivative over the retained boxes and graphs is bounded by a constant times
$$
 \int_{\|y\|\le R+2\sqrt r,\ B(iy)\ne0}
 \sum_{H\colon\ |H(iy)|\le C_1 R} |\partial_j H(iy)|\,dy .
$$
Indeed each derivative at the center is controlled by the integral of its modulus over $m'+[0,1]^r$ on the imaginary slice, and the cubes have disjoint interiors.

Hold all coordinates but $y_j$ fixed. Along this line the integral of the sum is $O(R)$ uniformly. The roots can be enumerated semialgebraically, for example in lexicographic order of their real and imaginary parts. By semialgebraic cell decomposition and monotonicity, uniformly in the remaining coordinates and in $R$, the restricted root graphs split into boundedly many points and intervals on which they are continuous and both real and imaginary parts are monotone. On those intervals the roots agree locally with holomorphic branches since $B(iy)\ne0$. The speed is $|\partial_j H|$, and its integral is bounded by the sum of the variations of the two parts, at most $4 C_1 R$ per interval. Integration over the other coordinates gives $O(R^r)$ as required. This proves the box estimate and (1).

