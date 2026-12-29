# Exponential points above a moving hypersurface

Write $\mathbb T^n=(\mathbf C^\times)^n$ and use coordinatewise exponentiation. Here is a sufficient condition for [Zilber's exponential-algebraic closedness, ProofAtlas 269](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). It concerns a possibly nonlinear hypersurface and permits algebraic dependence between the two projections.

**Theorem.** Let $V\subset\mathbf C^n\times\mathbb T^n$ be irreducible of dimension at least $n$, with additive projection dense in a hypersurface $X$. Assume $V$ is free, meaning no nonzero integral linear combination of the additive coordinates or nontrivial monomial of the torus coordinates is constant. Write $S$ for the common kernel in $\mathbf C^n$ of all integer rows $m$ such that $w^m$ is algebraic over $\mathbf C(X)$ on $V$. If
$$
 X+S\ne X ,
 \tag{1}
$$
then the points $(z,\exp z)$ are Zariski dense in $V$. In every nonempty Zariski open one may take a smooth point transverse to the exponential graph.

In particular this works whenever the geometric generic torus fibre is multiplicatively free. Condition (1) says that some direction of the smallest subtorus supporting that fibre up to translation moves $X$. It implies rotundity. Indeed a linear quotient by a rational subspace $L$ has full additive image dimension unless $X+L=X$. In that case the deficit is one and $S$ is not contained in $L$, so the torus quotient has positive dimension on the generic fibre.

The general question remains open here, including the case of a hypersurface cylindrical along all of $S$. For the linear product theorem and background see [Gallinaro](https://arxiv.org/abs/2203.13767). For dominant additive projection see [Aslanyan, Kirby and Mantova](https://arxiv.org/abs/2105.12679).

The argument develops the local graphs and contours in *Exponential-algebraic closedness with a curve in the torus*. Two new difficulties occur. The curve in the torus can degenerate as the additive coordinates tend to infinity. We match the resulting logarithmic displacements on a connected graph of components. Also the characters algebraic over $X$ can introduce rapidly oscillating phases at lattice points. A divided difference argument detects persistent resonances, which we exclude by monodromy.

## 1. Coordinates and scales

Fix a nonempty open in the smooth locus of $V$. A simultaneous integral unimodular change on additive coordinates and torus characters preserves the problem. Write
$$
 z=(x,y),\qquad w=(u,v),\qquad
 x\in\mathbf C^k,\quad y\in\mathbf C^s,\quad k+s=n,
$$
so the characters algebraic over $\mathbf C(X)$ are exactly those in the $u$ coordinates. This is possible since their lattice is saturated. Thus $S$ is the $y$ space. The coordinates $u$ are algebraic over $X$ and multiplicatively independent modulo constants. On a geometric generic fibre the $v$ coordinates have no monomial relation modulo constants, since a relation there would give algebraicity over $\mathbf C(X)$.

We may work with a smooth projective geometrically irreducible curve in a model of the geometric generic fibre on which the same holds, omitting finitely many points to map to our prescribed open. Here and below all these algebraic data can be taken over a finite extension of $\mathbf C(X)$. To justify the reduction, take a smooth projective model. Its finitely many prime divisors supporting zeros and poles of the $v_j$ have order vectors spanning $\mathbf R^s$ by projectivity and multiplicative freedom. General successive very ample sections give by Bertini a smooth irreducible curve meeting each such divisor transversely at ordinary points off the others. Thus the restricted order vectors still span. Use the original smooth model if already a curve. The curve maps immersively to the fibre on a dense open. Spreading out, we may use its family on an open of a finite cover étale over a smooth open of $X$, mapping immersively to $V$ there.

Write $X=V(P)$ with $P$ irreducible. Its maximal $y$-degree is positive by (1). Among the terms of maximal $y$-degree take those of maximal $x$-degree, forming a bihomogeneous polynomial $P_*$. At one of the punctures of our curve the order vector $c$ has $\partial_c P_*\ne0$ as a polynomial, by spanning. Order vectors sum to zero by the divisor theorem. By an integral change in the $y$ block take $c=m e_s$, $m>0$. Put $y=(y',y_s)$.

Use a small positive parameter $t$ with
$$
 T=t^{-M},\quad R=t^{-N},\quad 0<M<N,\qquad
 x=T\xi,\quad y'=R\eta,\quad y_s=R b(t,\xi,\eta).
 \tag{2}
$$
Choose the ratio of positive integers $N/M$ large enough that $P_*$ is the leading part for this scaling. Near generic purely imaginary $(\xi,\eta)$ we have a graph as in (2), with $b$ holomorphic up to $t=0$, for each finite root $b_0$ of $P_*(\xi,\eta,b_0)=0$. Also we can lift the graph to the finite cover and write
$$
 \log u=A\log t+U(t,\xi,\eta)
 \tag{3}
$$
with integral $A$ and holomorphic $U$. We allow multiplying $M,N$ simultaneously by a common integer at any finite number of steps.

Here are details of root extraction, a parameter variant of [the GLn Newton–Puiseux argument, theorem newton](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/ZilberPink/SiegelEffective/PointCount/NewtonPuiseux.lean#L128). Avoid the zeros of the leading nonzero $t$-coefficients of the leading coefficient and discriminant in the last variable and of any finite list of denominators and exceptional polynomials on the base, using norms down finite covers. These choices can be made on the imaginary slice by polynomial uniqueness. On a punctured disc times a smaller polydisc the finite covers are then unramified. A power substitution kills their monodromy. Bounded roots near each finite limiting root exist by the argument principle and extend by removability. All other algebraic functions on fixed sheets have at most polynomial growth by the root bound after the same preparation. Thus every nonzero algebraic function on the sheet under consideration is a power of $t$ times a holomorphic unit after shrinking and recentering, by its Laurent expansion. This proves (2)–(3). All such choices are for finite lists at a time.

For a lattice vector $l\in\mathbf Z^k$ put $\xi_0=2\pi i l/T$. With $\eta$ still free, solve
$$
 \xi=\xi_0+t^M(A\log t+U(t,\xi,\eta)).
 \tag{4}
$$
The implicit function theorem gives $\xi=\Xi(t,\xi_0,\eta)$, enforcing $\exp x=u$. It is holomorphic in $(t,t^M\log t,\xi_0,\eta)$ near the limiting parameters, treating the first two arguments as independent. Set
$$
 G(t,\xi_0,\eta)=R b(t,\Xi,\eta).
$$
In particular $G/R=b_0(\xi_0,\eta)+O(t^\epsilon)$ for some $\epsilon>0$, also with derivatives on smaller polydiscs. Functions such as $G$ have convergent series in powers of $t$ with polynomial coefficients in $\log t$ and holomorphic dependence on the other parameters. The powers are bounded below and tails after any fixed order admit the corresponding asymptotic estimates by Taylor expansion. We use the same convention when $k=0$ with (4) empty.

## 2. Local charts for the moving curve

We describe the needed degenerations with parameters $p=(\xi,\eta)$ before imposing (4). After generic recentering there is a connected graph of compact smooth curves at $t=0$. Its vertices have rational labels $D_i\in\mathbf Q^s$. At a point on component $i$ off crossings and marks one has, on a local sheet,
$$
 \log v=D_i\log t+L(t,p,q)
 \tag{5}
$$
with $q$ a coordinate on a disc and $L$ holomorphic in a root of $t$, $p$ and $q$. A mark with order vector $c$ on $i$ gives
$$
 \log v=D_i\log t+c\tau+L(t,p,e^\tau)
 \tag{6}
$$
for $\Re\tau$ sufficiently negative. In particular the vectors at the marks include the chosen puncture and span, with sum zero, allowing repetitions as explained below.

Here is a construction. The algebraic sheet over the punctured parameter neighborhood can be treated on a smooth algebraic base with local coordinates $(t,p)$ at general points of $t=0$. Indeed after the power substitution take the normalization of the parameter space in the field of the sheet. Above the analytic polydisc this finite normalization is a disjoint union of copies of the polydisc after shrinking at a generic center. The sheets over the punctured disc extend separately by boundedness of integral generators, and the resulting finite birational maps are isomorphisms by normality. This also permits further generic algebraic choices along the central divisor. Use the geometrically integral curve over this base, with punctures split into sections by including their finite fields of definition from the start.

Take a proper model and a log resolution of the total space including $t=0$, all omitted points, zeros and poles and the complement of the good open for our family. Use [resolution and principalization in characteristic zero](https://www.math.purdue.edu/~wlodarcz/singularities/Resolution.pdf#page=3). By generic smoothness over the $p$ space applied to the total space and all strata, over a general $p$ we have a smooth surface locally, with a simple normal crossings divisor. The central fibre is connected by [Stein factorization](https://stacks.math.columbia.edu/tag/0AY8) since the base is normal and the proper generic fibre geometrically integral. Its reduced components give our graph. Near the central fibre the only extra divisors are horizontal marks meeting the fibre at ordinary points, after excluding exceptional parameter loci. Indeed divisors not dominating the base and not over $t=0$ can be avoided near a general point of $t=0$ by properness. Horizontal sections are sections there by properness over the generic discrete valuation ring followed by shrinking. In particular each designated mark meets a multiplicity-one component. The order vectors at the marks are exactly the generic ones, with a vector counted once for each separate marked point giving it.

Let $m_i$ be the multiplicity of component $i$ in $t$ and put $D_i=\operatorname{ord}_i(v)/m_i$. The local forms follow by taking a coordinate $r$ with $t=r^{m_i}$ away from vertical crossings. At a crossing of $i,j$ we have local coordinates $r,h$ with
$$
 t=r^{m_i}h^{m_j},\qquad
 v=r^{m_iD_i}h^{m_jD_j}\cdot\text{units},
$$
absorbing a unit of $t$ into a coordinate. Thus for $0<\lambda<1$ take $r=t^{(1-\lambda)/m_i}e^{\tau/m_i}$ and $h=t^{\lambda/m_j}e^{-\tau/m_j}$.

For bounded $\tau$ this yields a chart with log term $((1-\lambda)D_i+\lambda D_j)\log t$, plus $(D_i-D_j)\tau$ and a holomorphic error tending to a constant in $\tau$. All charts are holomorphic also in $p$ near the chosen center by smoothness of the strata.

We record a matching property. Fix a real nonzero row $a$ on $\mathbf R^s$. For **any** real number $d$ one can choose one of the charts so that
$$
 \log v=D\log t+L_0(p,q)+o(1),\qquad aD=d,
 \tag{7}
$$
and at the central $p$ the real part of $aL_0$ takes any prescribed real value at a point with nonzero complex derivative, choosing the disc suitably. In (6) one can use $\tau=\lambda\log t+q$ for fixed $\lambda>0$.

Indeed assign to the graph the heights $aD_i$, extending linearly across edges and on marked rays by $a(D_i+\lambda c)$. Rays go to both infinities. A path from below to above the level gives a crossing in an edge or ray with nonzero slope, or a vertex on the level incident with a nonzero slope. In the first two cases the term in $q$ has nonzero slope and we are done. At the vertex the limiting real function in (5) is the log modulus of the componentwise meromorphic functions $v_j^{m_i}/t^{m_iD_{i,j}}$ restricted to the component, summed with weights $a_j/m_i$. The nonzero slope gives a nonzero logarithmic singularity. The residues sum to zero, so the function tends to both infinities. Its critical points off the marks and crossings are finite by the nonzero meromorphic differential. The complement of this finite exceptional set and all marks and crossings is connected, proving the claim.

## 3. Escape and irrational normals

Take generic purely imaginary centers $(\alpha,\beta)$ for $(\xi_0,\eta)$, and choose $l$ with $\xi_0=\alpha+O(T^{-1})$. Write
$$
 D_R=\Re G(t,\xi_0,\beta),\qquad J_R=\Im G(t,\xi_0,\beta).
$$
First suppose some leading root $b_0$ has nonzero real part at such a center. We may take that part negative by changing the sign of $(\beta,b_0)$ by homogeneity in $y$. Thus $-D_R\asymp R$. Choose $j\in\mathbf Z^s$ with
$$
 2\pi i j-(R\beta,iJ_R)=O(1).
 \tag{8}
$$
Insert (6) for the designated mark $c=m e_s$ in the equations
$$
 y'=2\pi i j'+\log v',\qquad
 2\pi i j_s+\log v_s-G(t,\xi_0,y'/R)=0
 \tag{9}
$$
using (4) in $p=(\Xi,y'/R)$. For each $\tau$ on the closed disc of radius $\delta |D_R|$ about $D_R/m$, for small fixed $\delta>0$, solve the first equation by contraction. Indeed the center of the contraction ball is $2\pi i j'+D_i'\log t+c'\tau$, the radius can be fixed larger than the bound on the holomorphic term, and its derivative in $y'$ is $O(1/R)$. In this case $c'=0$, so $y'-R\beta=O(|\log t|)$. The second equation becomes
$$
 -D_R+m\tau+O(1+|\log t|)=0.
$$
Rouché's theorem gives a unique simple zero. These points are transverse by the two nonsingular implicit eliminations and the last simple zero.

Otherwise take $b_0$ purely imaginary along the imaginary slice. Then
$$
 a=(-D_\eta b_0(\alpha,\beta),1)
$$
is real. Inspect the real part of the convergent expansion of $G$ on that slice. At a generic center, if its first growing term has magnitude larger in order than $|\log t|$, then $|\log t|=o(|D_R|)$ and $D_R=o(R)$. Terms vanishing identically on the slice still vanish at the rounded $\xi_0$. Choose a mark with $ac$ of sign opposite to $D_R$ by spanning and balancing. Now take the disc of radius $\delta |D_R|$ about $D_R/(ac)$, keeping the real part strictly negative of order $|D_R|$. The same contraction gives $y'-R\beta=O(|D_R|)$. As the derivative in $y'$ of $G(t,\xi_0,y'/R)$ tends to $D_\eta b_0$ and its second derivatives are $O(1/R)$, we obtain
$$
 -D_R+(ac)\tau+o(|D_R|)=0.
$$
Again there is a simple root.

We may thus assume on a box of imaginary directions
$$
 \Re G(t,\xi_0,\beta)=d(\xi_0,\beta)\log t+e(\xi_0,\beta)+o(1)
 \tag{10}
$$
with real analytic coefficients. If some $a$ is irrational as a direction, choose such a center avoiding all earlier algebraic exceptions. This is possible since if $a$ varies the rational directions form a countable union of nowhere dense real analytic sets. Use (7) with $d=d(\alpha,\beta)$ and choose $q_0$ so
$$
 \Re (a L_0((\alpha,\beta),q_0))=e(\alpha,\beta)
$$
with nonzero derivative of the complex function.

Write the difference in (8) as $i\Delta$. The first contraction of (9) now applies on a fixed small $q$-disc about $q_0$ giving $y'-R\beta=O(1+|\log t|)$. The second left side uniformly becomes
$$
 a\big(L_0((\alpha,\beta),q)+i\Delta\big)-e(\alpha,\beta)+o(1).
$$
Indeed the terms in $\log t$ cancel by (7), and errors of order $O(t^\epsilon+1/T)$ in the linearization or in (10)'s coefficients times $|\log t|$ tend to zero. Since $a\mathbf Z^s$ is dense in $\mathbf R$, by a finite net on the bounded interval of initial errors we can adjust $j$ by one of finitely many fixed shifts so that the imaginary part at $q_0$ is as small as desired. Rouché's theorem on a sufficiently small fixed circle again gives a simple root.

## 4. Reduction of the rational direction

It remains that all normals on an open box are rational directions. They are then constant by continuity since their last coordinate is one. The leading root $b_0$ is linear in $\eta$ with rational coefficients and no constant term, by homogeneity in $y$. Indeed scaling $\eta$ by a scalar near one scales each root the same way, using separation among distinct roots on this open. If $s=1$ the leading root is simply zero. Thus $P_*$ is divisible by the linear equation of this rational hyperplane. By a unimodular change in $y$ take the hyperplane to $y_s=0$ and repeat the graph construction for its zero root at generic imaginary directions. The new leading root is zero and the estimates for $G/R$ hold with $b_0=0$.

If the real part grows faster than $|\log t|$ on a smaller box, use the second argument of Section 3 with $a=e_s^*$. Thus we may again assume (10) on the imaginary slice. In particular for some fixed $\epsilon>0$ we have on smaller **complex** polydiscs
$$
 |G|+\|D_\eta G\|=O(R t^\epsilon).
 \tag{11}
$$

The function $v_s$ is nonconstant on the generic curve. We will invert this finite map to the projective line at the moving value $\exp G$. Prepare a finite list of bad values $B_j$ algebraic over $X$. Include all finite nonzero branch values, images of excluded points and zeros or poles of any coordinate. Also for each of $v_1,\dots,v_{s-1}$ choose a nonzero polynomial equation over the polynomial ring in $v_s$ with coefficients in the base field of the curve. Include the nonzero finite roots in $v_s$ of each nonzero coefficient polynomial. These choices work after shrinking the base to an open, by spreading out the smooth projective curve, its finite map and the finite bad sets. Apply the extraction in Section 1 to all of them, with any further power substitution needed. In particular after (4) each
$$
 \log B_j=b_j\log t+U_j(t,\Xi,\eta)
$$
with $U_j$ holomorphic, in these coordinates, and $b_j$ an integer. Use a fixed choice of each logarithm. Leading coefficients of all the coefficient polynomials have the corresponding unit preparations as well.

We need to avoid the bad values by at least a power of $t$ on a ball larger than the size of the logarithms that will enter the contraction. We prove this next.

## 5. Avoiding persistent phase coincidences

Put
$$
 F_j(t,\xi_0,\eta)=G(t,\xi_0,\eta)-\log B_j .
$$
We claim that along a sequence $t\to0$ one can choose $\xi_0=2\pi i l/T$ and $y'_0=2\pi i j'$ with $\eta_0=y'_0/R$ in our smaller imaginary boxes such that on
$$
 \|y'-y'_0\|\le t^{-\delta},\qquad\eta=y'/R
 \tag{12}
$$
for some fixed $0<\delta<\epsilon$, all the functions $|\exp F_j-1|$ are bounded below by a power of $t$ and vary by at most a fixed multiplicative factor. All exponents and constants can depend on the data. When $s=1$ the ball has no coordinates.

First suppose some term of the expansion of $G$ growing in magnitude involves $\eta$ nontrivially. By (10) the only possible real variation of growing order is $d(\xi_0,\eta)\log t$, and when $d$ varies with $\eta$ we take a box where $d$ avoids every $b_j$. Then (11) implies $o(1)$ variation of $F_j$ on (12), proving the claim there with arbitrary grid centers in that box.

Otherwise the growing variation in $\eta$ is imaginary. Along one imaginary coordinate, on a fixed smaller box each $\Im F_j$ has derivative of constant sign and magnitude comparable with a common $H(t)\to\infty$, by the first varying term. Fix other parameters on their grids. The proportion of grid points along that coordinate within distance $\rho$ in phase of $2\pi\mathbf Z$ is $O(\rho+H(t)/R)$, since there are $O(H(t))$ such phase intervals, each with preimage of length $O(\rho/H(t))$. By (11) this can be made small enough to avoid all bad phases simultaneously. Again variation on (12) is $o(1)$, proving the claim.

We are left with all growing terms independent of $\eta$. Then the variations with $\eta$ are bounded even on smaller complex polydiscs by holomorphic uniqueness. Some $F_j$ may be entirely independent of $\eta$. We first handle these.

**No polynomial identity.** For any fixed sufficiently small $t>0$, such an $F_j$ cannot be polynomial in $\xi_0$. Otherwise on an open of a finite cover of $X$ we have
$$
 y_s-\log B_j=P_1(x-\log u)
 \tag{13}
$$
for a polynomial $P_1$, by (4) and the invertible change of local coordinates. Continue around divisors on a smooth projective model of the cover on which all these functions before taking logarithms are rational. Loops at ordinary divisor points change $(\log u,\log B_j)$ by $2\pi i$ times their orders. The order vectors for $u$ span $\mathbf R^k$ by multiplicative freedom and projectivity. The projection $x-\log u$ contains an open by (4). Therefore the finite differences of $P_1$ in a basis of these period vectors are constants, each $2\pi i$ times an integer. It follows that $P_1$ is affine linear with rational linear part, since its derivatives are polynomials periodic in a basis of directions. Clearing denominators, the same monodromies say that the corresponding monomial quotient of $B_j$ by the $u$ coordinates has zero divisor and is constant. Equation (13) contradicts additive freedom. This includes $k=0$, in which case an $\eta$-independent $F_j$ is impossible.

**A divided difference.** If this list of $\eta$-independent functions is nonempty, choose an integer $d_0$ with $M d_0>N$. For every listed function, some derivative of order $d_0$ in $\xi_0$ is not identically zero by the exclusion of (13). Choose a single integral direction $h$ making the $d_0$th directional derivative nonzero as a germ for every one of them. This is possible by polynomial uniqueness on $\mathbf Z^k$. Take a generic imaginary center $\alpha$ where the leading nonzero power and log coefficients of all these derivatives are nonzero. In making this choice also require, for functions depending on $\eta$, that the first coefficient genuinely involving $\eta$ still does so at $\alpha$.

Consider $1+d_0 J$ consecutive lattice choices $l=l_0+q h$, $0\le q\le d_0 J$, where $J$ is the length of the independent list and $l_0$ rounds $T\alpha/(2\pi i)$. At least one choice satisfies
$$
 \operatorname{dist}(F_j,2\pi i\mathbf Z)\ge t^{C_0}
 \tag{14}
$$
for all listed functions and some large fixed $C_0$. Otherwise one function is within $t^{C_0}$ at $d_0+1$ of these arguments. Take integer weights on those indices annihilating polynomials in $q$ of degree $<d_0$ but not $q^{d_0}$, by the Vandermonde determinant. The weighted sum tends to zero since it is $O(t^{M d_0-N})$. It is asymptotic to a nonzero constant times $t^{M d_0}$ times the leading term of the directional derivative at $\alpha$. Indeed the divided difference is a fixed multiple of the average of that derivative along the shrinking segment with the step size to the $d_0$th power, by repeated integration or the simplex formula for divided differences. After normalization by its leading term the derivative converges uniformly there. Thus the sum has magnitude much larger than $t^{C_0}$ for sufficiently large $C_0$, uniformly over the finitely many possible patterns. Yet it lies within $O(t^{C_0})$ of $2\pi i\mathbf Z$, a contradiction. This proves (14) and the claim for the independent list. If that list was empty use any rounded choice at a generic $\alpha$.

**The remaining functions.** With these $\xi_0\to\alpha$, fix an imaginary base point $\eta_*$ in the box. For each remaining function the difference
$$
 F_j(t,\xi_0,\eta)-F_j(t,\xi_0,\eta_*)
$$
divided by some bounded positive scale $\lambda_j(t)=t^{a_j}|\log t|^{c_j}$ tends locally uniformly to a nonconstant holomorphic function in $\eta$. This follows from the first coefficient depending on $\eta$ and the choice of $\alpha$. We may shrink so all these differences have modulus less than one. Subtract a multiple of $2\pi i$ from each $F_j$ so the initial imaginary part has modulus at most $\pi$. Along a subsequence, the initial value divided by $\lambda_j$ has finite limit or escapes to infinity. In the first case avoid the zeros of the nonconstant normalized limit on a fixed smaller complex polydisc about an imaginary point. There $|F_j|$ after subtraction is comparable to $\lambda_j$. In the second case it is comparable to the initial modulus, which dominates $\lambda_j$. The imaginary parts stay within $\pi+1$ of zero. Hence on that polydisc the functions $|\exp F_j-1|$ have the required lower bound and comparability, since the real parts vary by at most one. Choose the grid point $\eta_0$ in its interior. This completes the proof of (12).

## 6. Inversion and contraction

On (12) the value $E=\exp G$ and all $|E-B_j|$ in modulus lie between fixed powers of $t$ and vary by bounded factors. For $E$ this follows from (10) at the center and (11) on the ball. For the differences use Section 5 and $E-B_j=B_j(\exp F_j-1)$. Thus by factoring each coefficient polynomial of Section 4, its nonzero coefficients after evaluation at $E$ have the same bounds. The inverse of the curve map $v_s=E$ over this ball has a holomorphic branch, by properness, avoidance of the exceptional values and simple connectivity. It lands on our chosen open.

Each remaining coordinate $v_i$ on the branch has modulus between fixed powers of $t$ and varying by at most a bounded factor. Indeed at a nonzero root of its polynomial equation, the term of largest magnitude has another term comparable in magnitude. By comparing the two powers and their coefficients at the center we obtain a finite union of intervals of bounded multiplicative ratio containing all root moduli in the ball. Each lies between fixed powers of $t$. The modulus on one continuous branch stays in one connected component of this union, proving the assertion.

Take holomorphic logarithms of $v'$ with bounded imaginary parts at the center. Their real parts are $O(1+|\log t|)$ throughout the ball. The interior gradient estimate for harmonic functions applied on each complex coordinate line gives derivatives $O(t^\delta(1+|\log t|))$ on the concentric half-ball. Consequently
$$
 y'=y'_0+\log v'(y')
$$
is a contraction on a closed ball of radius $C(1+|\log t|)$ for sufficiently large fixed $C$ and small $t$ in our sequence. This solves all remaining equations. For $s=1$ the final contraction is empty. The elimination (4), the unramified inversion and the last contraction all have invertible linearizations in the eliminated variables. Thus transversality holds on the chosen family and hence on $V$. The prescribed open was arbitrary, proving the theorem.

