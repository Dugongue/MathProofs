# Prescribing the zero class of the Kobayashi pseudodistance on a smooth hypersurface

*Written research argument. Independent verification is pending. No priority claim is made.*

**Research note. The proofs have not been independently refereed.**

## Abstract

A smooth canonically polarized hypersurface can have a unique nonsingleton Kobayashi zero class with any finitely presented fundamental group. The ambient hypersurface can be simply connected of dimension seven, defined over the rationals. For one fixed hypersurface, null-homotopy of loops in this class is undecidable. The analytic result is a disk estimate outside an arbitrary prescribed projective scheme. We use Brotbek's moving Fermat equations. The issue is to bound disks uniformly even when some coordinates are very small but do not vanish identically. We divide resultants by a moving linear factor with a controlled smooth error, then take a maximum over coordinate subsets. A comparison of successive subsets makes the curvature error small wherever a metric attains that maximum.

## 1. The statement

Write $d_X$ for the Kobayashi pseudodistance on a complex space $X$. A zero class consists of all $y$ with $d_X(x,y)=0$ for a given $x$. Topology on such a class always means the ordinary subspace topology on complex points.

**Theorem 1.** Let $S\subset\mathbf P^q$ be a projective scheme over $\mathbf C$ or $\mathbf Q$. Embed its ambient space linearly in $\mathbf P^N$, with $N\ge 3$ and $N-q>\dim S$. In every sufficiently large degree there is a smooth hypersurface $H\subset\mathbf P^N$ containing $S$, over the same field, with the following property. For every compact $K\subset H(\mathbf C)\setminus S(\mathbf C)$, there is a constant $C_K$ such that every holomorphic disk $f:\mathbb D\to H(\mathbf C)$ with $f(0)\in K$ satisfies

$$
\|f'(0)\|_{\rm FS}\le C_K.
$$

In particular $d_H(x,y)>0$ for distinct points unless both belong to $S$. For input over $\mathbf Q$ a suitable equation can be computed.

Theorem 1 concerns disks in the whole hypersurface, including disks crossing the prescribed locus. It strengthens the entire-curve exclusion of *Stable maps of every degree and entire curves on a smooth hypersurface* for a different choice of equation. We make no comparison of infinitesimal moduli for the equation below. We use [Brotbek's construction](https://doi.org/10.1007/s10240-017-0090-3) of hyperbolic hypersurfaces, especially the division of the differentiated terms and the finite-intersection argument. The additional step concerns passage between coordinate strata. An argument for maps whose images lie in a fixed coordinate space would give no estimate for disks approaching it from outside.

**Theorem 2.** Given a finite presentation of a group $G$, one can construct a smooth hypersurface $H/\mathbf Q$ in $\mathbf P^8$ with ample canonical bundle and a point $o\in H(\mathbf Q)$ such that the unique nonsingleton zero class is the class of $o$, a projective surface with fundamental group $G$. Every point of that surface lies on a rational curve, and every entire curve with nonconstant image lies in the surface. The complex hypersurface is simply connected.

## 2. Moving rows on a compact space of jets

Fix homogeneous generators $G_j$ for the ideal sheaf of $S$ in degree $a$ after twisting to global generation. Choose rational coordinates when appropriate so that the coordinate vertices avoid $S$. Put $k=N-1$. Write $\nu(x)$ for the vector of degree-$k$ monomials of a vector $x\in\mathbf C^{N+1}$, with multinomial weights so that $\|\nu(x)\|=\|x\|^k$.

For an immersed curve germ with local lift $x(t)$, take the projective class of

$$
W_k=\nu(x)\wedge \nu(x)'\wedge\cdots\wedge\nu(x)^{(k)}.
$$

The wedge is nonzero. In an affine chart one can use powers from zero to $k$ of a linear coordinate having nonzero derivative. Let $Z$ be the closure of the pairs $([x],[W_k])$ in the product of projective spaces. It is projective, computable by elimination and of dimension at most $N(k+1)$, by parametrizing the Taylor coefficients in affine charts. The decomposable vector $W_k$ represents a $(k+1)$-plane in the dual of the space of degree-$k$ forms. In an affine chart this is a plane of functionals on order-$k$ local Taylor polynomials. The identification holds also on the boundary, since the degree-$k$ forms give every Taylor polynomial at every point.

Take an integer $\delta>N(k+1)+k+1$. With $r$ large and $a+k\le e<a+k+\delta$, set

$$
F=\sum_{|B|=\delta} A_B(x)x^{(r+k)B},\qquad
A_B\in H^0(\mathbf P^N,\mathcal I_S(e)),\qquad
d=e+(r+k)\delta .
$$

Here $B$ is a multi-index and all $A_B$ vary independently. These choices cover all sufficiently large degrees. The general equation is smooth. Off $S$ the linear system has no base point. On $S$ the normal derivatives in the $N-q$ new coordinate directions can be prescribed independently at each point using a nonzero monomial and multiples of the linear equations of $\mathbf P^q$. The incidence of singularities there has smaller dimension than the parameter space. We also require $H=(F=0)$ to avoid the vertices.

We describe the divided rows algebraically to fix their degrees. For $p=x$ a nonzero vector and $u$ a variable vector, form the Taylor polynomial of $A_B(u)u^{(r+k)B}$ about $p$ through order $k$, divided by $p^{rB}$. The coefficients are polynomial in $p$ even at the coordinate hyperplanes, since at most $k$ differentiations have been made. In the homogeneous term of Taylor order $j$, the degree in $p$ of the coefficients is $e+k\delta-j$. To turn this into a degree-$k$ form in $u$, use a coordinate $\ell$ with $p_\ell\ne0$, substitute $u-pu_\ell/p_\ell$ for the displacement and multiply each order-$j$ term by $(u_\ell/p_\ell)^{k-j}$. Multiply the result by $p_\ell^k$. This defines a polynomial degree-$k$ form in $u$ with coefficients homogeneous of degree $h=e+k\delta$ in $p$. It agrees on $u_\ell=p_\ell$ with the indicated Taylor polynomial times $p_\ell^k$.

Evaluating a basis of the plane represented by $w$ at $([p],[w])\in Z$ on these forms gives $k+1$ rows with columns indexed by $B$. Their exterior product is a polynomial
$T_\ell(p,w)$, linear in $w$ and of degree $(k+1)h$ in $p$. The formula makes sense globally even where $p_\ell=0$. For the actual disk, at $p=x(t)$ and $w=W_k(t)$, each row regarded as a degree-$\delta$ polynomial in variables $Y_i$ vanishes at

$$
Y_i=p_i^r.
\tag{1}
$$

Indeed in the chart one may rescale the varying lift to have constant $\ell$-coordinate, which changes the derivative basis by an invertible triangular transformation. After multiplication by $p^{rB}$ and summation the Taylor evaluations are those of $F$, hence zero. The assertion wherever $p_\ell=0$ follows by continuity if the disk leaves this hyperplane. If it lies in the hyperplane, the polynomial formula still holds for the rows evaluated on its derivatives. In fact, each substituted expression after clearing denominators is a product involving $u_\ell$ or $p_\ell$ because $k>0$, and thus vanishes on that hyperplane when $p_\ell=0$.

For an index set $I\subset\{0,\ldots,N\}$ with $|I|\ge2$, write $n=|I|-1$, and restrict row polynomials to $\mathbf P^n$ by setting the other $Y$ coordinates to zero. We impose the following condition for every $I$ and every $\ell$ with $p_\ell\ne0$, whenever $p$ lies outside $S$ and $p_i\ne0$ for $i\in I$.

* For every $([p],[w])\in Z$ the restricted rows are independent and their common zero set is finite or empty.

For fixed $p,w$ the restricted matrix varies surjectively. Every active monomial is a unit at $p$ in local coordinates and a nonvanishing generator times forms of degree $e-a\ge k$ supplies arbitrary Taylor coefficients. The rank-deficient matrices have codimension at least $\delta+1-k>\dim Z$. The systems with a positive-dimensional common zero set have codimension at least $\delta+1$. Indeed, among the first $n$ equations consider the first failure to cut dimension properly starting in $\mathbf P^n$. At that stage the next form vanishes identically on a component of positive dimension of the preceding intersection. For each fixed preceding system there are finitely many such components. Restriction to one has rank at least $\delta+1$ by powers of a nonconstant ratio of two linear forms. Counting dimensions in this incidence proves the claim. Thus a nonempty open of the coefficients fulfills all conditions simultaneously, including at limiting jet planes. We fix such coefficients.

## 3. Uniform algebraic lower bounds

Contract $T_\ell$ by arbitrary constant $k$-covectors in the exterior algebra on the row space's ambient vector space. Each contraction gives a single degree-$\delta$ form in $Y$. Take $n$ such contractions, keeping their coefficients as independent indeterminates, restrict the forms to $I$ and take their homogeneous resultant with the linear form $\sum_{i\in I} L_iY_i$. Denote by $R_I(p,w;L)$ the vector of coefficients in the contraction indeterminates for all charts $\ell$, retaining $L$ as polynomial variables. We use the usual multivariate resultant, which vanishes exactly at a common projective zero and is homogeneous in each input. Its degree in $L$ is $\delta^n$. Its total degree in the contracted forms is $b_I'=n\delta^{n-1}$, so $R_I$ has degrees

$$
a_I'=b_I'(k+1)h \text{ in }p,\qquad b_I' \text{ in }w .
$$

When the rows are independent, contractions span their row space. Given a system with finite or empty base locus on $\mathbf P^n$, choose $n$ successive combinations cutting to a finite or empty set, then a linear form missing it. Thus $R_I$ is nonzero on the open set from Section 2.

Until otherwise specified use unit representatives $p,w$. Put
$\sigma(p)=c_0\| (G_j(p))_j\|$, where $c_0>0$ makes $\sigma\le1$, and

$$
u_I=\sigma(p)\prod_{i\in I}|p_i|,\qquad
\mu_I=\max_{j\notin I}|p_j|
$$

with empty maximum zero. There is an integer $M\ge1$, independent of $r$ and the good coefficients, such that for some $c>0$ depending on the chosen equation

$$
\|R_I(p,w)\|\ge c\,u_I^M.
\tag{2}
$$

Here and below norms of polynomials use fixed Hermitian norms on coefficient spaces. To see the uniformity, apply the affine Nullstellensatz on the cone of pairs representing $Z$. For each generator the polynomial $G_j(p)\prod_{i\in I}p_i$ times any coordinate of $w$ vanishes on the common zero set of the coefficients of $R_I$ on that cone, including the vertices. An exponent for membership in the ideal can be taken uniformly because all the degrees, numbers of variables and numbers of equations are bounded independently of $r$. More explicitly, one can work on the constructible set of tuples of polynomial coefficients satisfying this vanishing implication. On each irreducible parameter piece use the Nullstellensatz at its generic point and clear denominators to obtain identities on a dense open. Membership at the generic point reduces to a finite linear system and hence descends from the algebraic closure. Noetherian induction on the complement gives a finite list of exponents. This argument is effective by elimination, or one can enumerate simultaneous bounds on exponents and certificate degrees and check the universal implication by quantifier elimination over algebraically closed fields. Evaluating the identities on unit vectors proves (2). Take the maximum for the finitely many $e,I$.

## 4. Division with a controlled error

Let $y_I=(p_i^r)_{i\in I}$. For $y_I\ne0$, multiplication by $L(y_I)=\sum_{i\in I}L_i p_i^r$ on polynomials of degree $\delta^n-1$ is injective. Denote its Hermitian left inverse by $D(y_I)=(A^*A)^{-1}A^*$, with $A$ the multiplication matrix. This is smooth and $D(t y_I)=t^{-1}D(y_I)$ for $t\ne0$. Define

$$
Q_I=D(y_I)R_I .
$$

For arbitrary nonzero lifts this has homogeneities $a_I'-r,b_I'$ in $p,w$, respectively. We only use the expression on $\mu_I\le h_0$ for a fixed sufficiently small $h_0>0$. Since $H$ misses the vertices, its second largest coordinate on unit vectors has a positive minimum. Choose $h_0$ smaller than half that minimum. These domains contain the two largest coordinates in $I$, and $\|y_I\|$ is bounded below for fixed $r$.

At an immersed point of a disk, before the restriction of the $n$ contracted forms to $I$, all vanish at (1). The values of the restricted forms at $y_I$ are thus sums of discarded monomials, each containing at least one omitted $p_j^r$. Correct each restricted form by subtracting its value at $y_I$ times

$$
\left(\frac{\sum_{i\in I}\overline{(y_I)_i}Y_i}{\|y_I\|^2}\right)^\delta .
$$

The corrected resultant $\widetilde R_I$ is divisible by $L(y_I)$, since it vanishes for every $L$ with $L(y_I)=0$. The correction is polynomial in the contraction parameters. Taking their coefficients preserves the divisibility. On unit representatives
$\|\widetilde R_I-R_I\|\le C_r\mu_I^r$, where constants with subscript $r$ may depend on all the fixed data. Since $A D\widetilde R_I=\widetilde R_I$ and $AD$ is an orthogonal projection, (2) implies, after multiplying $Q_I$ by a fixed positive normalization constant, that its norm $\lambda_I$ on unit representatives satisfies

$$
0\le\lambda_I\le1,\qquad
\mu_I^r\le c_r u_I^M\ \Longrightarrow\ \lambda_I\ge c_r u_I^M
\tag{3}
$$

for some $0<c_r\le1$ uniform in $I$. In particular the full set satisfies the lower bound.

We record a curvature estimate with $\mathcal D=\partial_t\partial_{\bar t}$. Along the disk take holomorphic lifts $p,w$ of $[x],[W_k]$ that at the point in question are unit and have derivatives orthogonal to the respective lifts. This is possible by holomorphic scalar rescaling. Write $v_0,v_k$ for the Fubini–Study speeds of these two projective maps, so the derivatives have norms $v_0,v_k$. At $\lambda_I>0$ we have

$$
\mathcal D\log\|Q_I(p,w)\|^2
\ \ge\ -C_r\mu_I^{r-2}\lambda_I^{-2}(v_0^2+v_k^2).
\tag{4}
$$

Here the norm is evaluated on holomorphic lifts, without normalizing them as functions of $t$.

For detail, write $\widetilde R_I=R_I+E$. Along the lifted disk $E$ is a sum of omitted powers $p_j^r$ times smooth expressions in the lifts and their conjugates with bounded derivatives through order two on the compact region under consideration. This follows by using the discarded monomials in the correction formula before expanding the resultant. At the point, its first derivatives are $O_r(\mu_I^{r-1}v)$ and its mixed derivative is $O_r(\mu_I^{r-2}v^2)$, where $v^2=v_0^2+v_k^2$. Only first derivatives of holomorphic lifts enter mixed derivatives. To divide $\widetilde R_I$ exactly, use locally a holomorphic left inverse of $A$, obtained from an invertible minor. Finitely many such choices with bounded derivatives suffice on the compact region. On $\widetilde R_I$ they agree with $D$. Hence $Q_I$ is locally a holomorphic vector plus the difference of two smooth left inverses applied to $E$. Its holomorphic derivative is $O_r(v)$, its antiholomorphic derivative $O_r(\mu_I^{r-1}v)$ and its mixed derivative $O_r(\mu_I^{r-2}v^2)$. Differentiating the log squared norm, the pure holomorphic contribution is nonnegative by Cauchy–Schwarz. The mixed and antiholomorphic errors give (4), using $\lambda_I\le1$. Homogeneity shows the same curvature inequality in any holomorphic lifts.

## 5. A maximum over coordinate sets

Choose integers $B_m$ for $0\le m\le N-1$, starting at $B_0=1$ and taking
$B_m=2(M+B_{m-1})$. Put $\alpha=1/[4(M+B_{N-1})]$. Require $r$ large enough that

$$
(1+M/r)^{N+1}\le2,\qquad \alpha(r-2)>2.
$$

These requirements are independent of the constants in (3) and (4). For a small positive $\eta<1$ take the maximum over the domains $\mu_I\le h_0$ of the scores

$$
s_I=\eta^m u_I^{B_m}\lambda_I,\qquad m=N+1-|I|.
$$

We claim that at a disk point outside $S$ with nonzero derivative, the maximum is positive and every maximizing set satisfies

$$
\mu_I<\epsilon \lambda_I^\alpha
\tag{5}
$$

for any prescribed $0<\epsilon<h_0$, once $\eta$ is small enough depending on the equation and $\epsilon$. Indeed the set of all nonzero coordinates gives positivity by (3). Suppose a positive score violates (5). Add to $I$ a largest omitted coordinate, making the new product at least $u_I\epsilon\lambda_I^\alpha$. At any subsequent set $J$ stop when the hypothesis of (3) holds. Otherwise a further largest omitted coordinate is greater than $c_r^{1/r}u_J^{M/r}$. This process stops at latest at the full set and stays in the allowed domains. The final product is at least
$c'_r(u_I\epsilon\lambda_I^\alpha)^2$ by the first bound on $r$. The new score is therefore at least

$$
c''_{r,\epsilon}\eta^{m-1}
 u_I^{2(M+B_{m-1})}
 \lambda_I^{2\alpha(M+B_{m-1})}.
$$

This exceeds the original score for sufficiently small $\eta$, proving the claim. In particular no positive maximum occurs on the edge of an allowed domain. The maximum is continuous there by the finite number of candidates. It tends to zero on approaching $S$ because each score is bounded by $\sigma$. On each compact set away from $S$ it has a positive uniform lower bound on all the immersed disk lifts. Indeed positivity via the support of $p$ and (3) holds on the compact closure of the normalized lifts there, since relation (1) for contracted rows persists by continuity and the support set has $\mu_I=0$.

## 6. Disk curvature and the derivative bound

For $0\le j\le k$ use $W_j=\nu(x)\wedge\cdots\wedge\nu(x)^{(j)}$ and put

$$
U_j=\frac{\|W_j\|}{\|x\|^{k(j+1)}},\qquad
v_j=\|[W_j]'\|_{\rm FS}\quad (j\ge1).
$$

We keep $v_0$ for the speed of $[x]$ itself. At an immersed point, $U_0=1$, $U_1=\sqrt{k}\,v_0$ and the elementary Plücker identities give

$$
\mathcal D\log U_j^2=v_j^2-k(j+1)v_0^2 \quad(j\ge1),
\qquad
v_j=\frac{U_{j-1}U_{j+1}}{U_j^2}\quad(1\le j<k).
$$

For the first equality use the definition of Fubini–Study curvature on holomorphic lifts. For the second, differentiate the wedge. Only the last factor contributes. After orthogonal projection away from the original wedge the resulting norm is $\|W_{j-1}\|$ times the length of the component of $\nu(x)^{(j+1)}$ perpendicular to the first $j+1$ vectors. Dividing by $\|W_j\|$ gives the formula. In particular, for $d_j=j(j+1)/2$,

$$
U_j=(\sqrt{k}\,v_0)^j \prod_{i=1}^{j-1}v_i^{j-i}
\quad\text{and}\quad U_j\ge c_j v_0^{d_j}.
\tag{6}
$$

For the lower bound, by a unitary change of coordinates center the curve at $[1:0:\cdots:0]$ with tangent in the first affine direction $z_1$. Use the wedge minor belonging to $1,z_1,\ldots,z_1^j$. Its matrix is triangular with diagonal entries the respective factorials times powers of $z_1'$, up to the fixed positive Veronese weights.

Choose $b=1+\max_I b_I'$. Form the continuous density

$$
P=\left(\max_I s_I\right) U_k^b\prod_{j=1}^{k-1}U_j,\qquad
D=b d_k+\sum_{j=1}^{k-1}d_j.
$$

Use zero at nonimmersed points and points of $S$. Continuity at nonimmersed points follows from the boundedness of the scores and the vanishing of $W_1$. Define $P_I$ by using just one score. With $x,W_k$ as holomorphic lifts, the factor $\lambda_I U_k^b$ is a fixed positive constant times

$$
\|Q_I(x,W_k)\|\,\|x\|^{r-a_I'-k(k+1)b_I'} U_k^{b-b_I'}.
$$

Moreover $\mathcal D\log u_I^2\ge-(a+|I|)v_0^2$ where the score is positive. Consequently at a positive maximum for index $I$,

$$
\mathcal D\log P_I^2\ \ge\
(r-C_*)v_0^2+\sum_{j=1}^k v_j^2
-C_r\mu_I^{r-2}\lambda_I^{-2}(v_0^2+v_k^2),
$$

where one can take

$$
C_*=\max_I a_I' +k(k+1)b+\sum_{j=1}^{k-1}k(j+1)
 +(a+N+1)B_{N-1}.
$$

Take $r>C_*+2$ before choosing the equation. Now choose $\epsilon$ so small that the last coefficient is at most $1/2$ by (5), using $\alpha(r-2)>2$, and then choose $\eta$. From the product in (6) and $s_I\le1$ it follows that

$$
\mathcal D\log P_I^2\ge c \sum_{j=0}^k v_j^2
\ge c' P^{2/D}.
$$

To apply the disk maximum principle, maximize $(R^2-|t|^2)^2 P^{2/D}$ on the closed disk of radius $R<1$. At a positive maximum choose an attaining index. Its smooth candidate is defined on a neighborhood by (5) and attains the same local maximum after multiplication by the disk factor. The log curvature of the factor is $-2R^2/(R^2-|t|^2)^2$. Thus the maximum is at most $2D R^2/c'$. Let $R$ tend to one. This gives a uniform upper bound for $P(0)$, while (6) and the lower bound in Section 5 give $P(0)\ge c_K\|f'(0)\|_{\rm FS}^D$ for centers in $K$. This proves the disk estimate.

For $x\notin S$ choose a small closed metric ball around $x$ missing both $S$ and the other point $y$. By disk automorphisms the derivative estimate bounds ordinary speed by a fixed multiple of Poincaré speed over that ball. In any disk chain from $x$ to $y$ follow Poincaré geodesics up to the first exit. Their total length is bounded below by the ball radius divided by this multiple. This proves separation. All algebraic choices over $\mathbf Q$ can be made by enumeration and elimination by Sections 2 and 3. The later metric constants need never be computed. This finishes Theorem 1.

## 7. Extension and algebraicity

**Theorem 3.** Every holomorphic map from a punctured disk to $H$ whose image is not contained in $S$ extends holomorphically across the puncture. Every holomorphic map from the analytification of a smooth irreducible complex algebraic variety to $H$ whose image is not contained in $S$ is algebraic.

First consider a nonconstant punctured-disk map. On changing coordinates on the source, the density $P$ transforms by the absolute value of the coordinate derivative to power $D$, by triangularity for each wedge. Applying the disk maximum principle on disks centered at $t$ of radius $|t|/2$ gives $P(t)\le C|t|^{-D}$ near the puncture. In addition

$$
\mathcal D\log P^2\ge c v_0^2
$$

holds in distributions. Subtract a smooth local potential for $c v_0^2$. At every point of positivity a smooth candidate touches the resulting function from below with nonnegative Laplacian there. Harmonic comparison follows by the maximum principle, first adding a small positive multiple of the squared coordinate norm to make the inequality strict. The zeros are isolated since they are the critical points and the preimages of $S$. Across these zeros use the subharmonic extension theorem with value $-\infty$ by continuity of $P$.

Thus $\log P^2+2D\log|t|$ extends subharmonically across the puncture. Its Laplacian has locally finite mass, so the map has finite Fubini–Study area near zero. Almost every hyperplane has finitely many preimages there, counted with multiplicity. Indeed averaging the zero divisors of generic linear forms gives the pulled-back Fubini–Study form up to normalization by the Poincaré–Lelong formula and unitary invariance. Choose a basis of linear forms $L_0,\ldots,L_N$ such that these forms and each $L_i-L_0$ for $i>0$ have finitely many zeros near the puncture. The ratios $L_i/L_0$ omit $0,1,\infty$ on a smaller punctured disk and extend meromorphically by the classical big Picard theorem. This gives the asserted extension into the closed hypersurface.

On a smooth algebraic curve any such map is therefore algebraic by completion and Chow's theorem. For higher dimension we give the argument because curves mapping into $S$ are unrestricted. Compare the curve test in [Javanpeykar and Kucharczyk, *Algebraicity of analytic maps to a hyperbolic variety*](https://doi.org/10.1002/mana.201900098).

Restrict to a dense affine open of the source and take a finite Noether normalization to affine space. Work over a small polydisk avoiding the branch locus and such that all sheets map outside $S$ and into one projective coordinate chart. Such a polydisk exists because the excluded proper analytic subsets have empty interior on each sheet. For each target affine coordinate take the elementary symmetric functions of its values on the sheets. These are holomorphic on the polydisk and rational in each individual variable with the others fixed. Indeed the inverse image of a corresponding affine line supplies algebraic curves. Each component meeting the sheets maps outside $S$ somewhere, so the coordinate is rational on its normalization by the curve case. The symmetric functions are coefficients of the product of the corresponding field norm polynomials over the line.

A holomorphic separately rational function on a polydisk is rational there. Induct on dimension. In the last variable consider quotients of polynomials of degrees at most $m$. For fixed $m$ the parameters in the other variables admitting such a representation form a closed set. Existence amounts to linear dependence of $1,z,\ldots,z^m,h,zh,\ldots,z^m h$ in that variable, tested by all evaluation minors. By Baire some bound works on an open subpolydisk. Evaluate at $2m+1$ fixed distinct points in the last disk. The linear equations for numerator and denominator have coefficients rational in the parameters by induction. A nonzero solution over their rational function field gives the required quotient by cross multiplication and interpolation, since its denominator cannot vanish identically. The identity continues throughout the polydisk.

Each target coordinate is therefore algebraic over the rational function field of the source. Its polynomial relation continues from a sheet to the entire connected source as a meromorphic identity. A single-valued meromorphic function algebraic over this field is rational. Indeed the irreducible polynomial defines a connected finite étale cover on a dense smooth open after removing poles of coefficients and the discriminant. The meromorphic root is holomorphic there by normality and integrality and gives a section, forcing degree one by connectedness in the analytic topology. Finally the resulting rational map is regular everywhere. Its algebraic graph closure is also the ordinary closure of the graph on its domain of definition, and the given holomorphic extension forces singleton fibers. The projection is proper and quasi-finite, hence finite, and the source is normal. This proves Theorem 3.

## 8. The fundamental group of a zero class

We give the reduction explicitly. Replace the presentation complex of $G$ by a connected finite simplicial complex of dimension at most two with the same fundamental group, using polygonal generator loops, simplicial attaching maps and triangulated mapping cylinders capped by disks. Use the construction of [Kollár, *Simple normal crossing varieties with prescribed dual complex*](https://arxiv.org/abs/1301.1089) in dimension two. For clarity, take rational planes in $\mathbf P^3$ indexed by the vertices, in linear general position. Blow up all triple points corresponding to missing triangles. Then blow up the strict transforms of the double lines for missing edges. These latter centers are disjoint because all triples involving a missing edge are missing and the lines through a blown-up point have different tangent directions.

Let $S$ be the reduced union of strict transforms of the planes, excluding the newly introduced exceptional divisors. Each component is a plane blown up at finitely many points. Indeed, blowing up a line contained in a transformed plane has no effect on that plane, since the line is Cartier there, and a transformed nonincident plane misses the center by the first step. The remaining double curves are projective lines, the remaining triple intersections points, and the incidence complex is precisely the prescribed one. Every component is simply connected and rationally chain connected, including over the exceptional curves. Thus all points of $S$ are joined by chains of rational curves. The fundamental group of $S(\mathbf C)$ is $G$. To see this, triangulate compatibly with all the components. A loop can be subdivided into paths in individual components. Fix basepoints and paths across each double curve. Simple connectivity of the components and path connectivity of the double curves reduce every path to an edge path of the nerve, and a triple point gives the triangle relation. Conversely a triangulated homotopy subdivides into these relations, equivalently by the van Kampen theorem for the cover by open stars after subdivision.

Embed $S$ over $\mathbf Q$ by a projective embedding followed if necessary by general linear projection to $\mathbf P^5$. The secant closure has dimension at most five, and the union of embedded tangent spaces has dimension at most five as well since the surface lies in a smooth threefold. A general center avoids both, giving an embedding by separation of points and tangent vectors. All choices are effective by projective equations, elimination and enumeration. A rational point $o$ can be taken away from all intersections on one plane. Apply Theorem 1 with $q=5,N=8$ in degree greater than nine. Adjunction makes $K_H$ ample and the Lefschetz hyperplane theorem gives simple connectivity. The zero class of $o$ is precisely $S$, since $\mathbf P^1$ has identically zero Kobayashi pseudodistance. Any entire curve has zero distance between all image points, so the claimed assertion about entire curves also follows.

By [the Adian–Rabin theorem](https://arxiv.org/abs/2208.08560), no algorithm on these equations and marked rational points can decide simple connectivity of the marked zero class. This remains true if equations of the surface are supplied. There is a second version with the ambient equation and point fixed. Choose a finitely presented group with unsolvable word problem, as in the Novikov–Boone theorem. Fix finitely many based semialgebraic loops representing its generators using a compatible triangulation over the real algebraic numbers. For input a word, concatenate the corresponding loops and inverses. Null-homotopy within the zero class is exactly the word problem. In contrast all these loops are contractible in the ambient hypersurface.

Finally, whenever a connected projective scheme is itself rationally chain connected on complex points, Theorem 1 realizes its support as the only nonsingleton zero class provided it has positive dimension. The topological space obtained by identifying points at zero distance is then exactly the quotient collapsing that support to a point. Indeed the pseudodistance is continuous by the local disk bound from coordinate charts in the upper direction, so the induced continuous bijection from the compact quotient to the metric space is a homeomorphism.
