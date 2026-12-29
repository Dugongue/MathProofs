# Sharp Betti growth on real maximal compact subgroups

Let $G$ be a connected commutative algebraic group over $\mathbb R$, of algebraic dimension $n$, with a fixed locally closed embedding into $\mathbb P^N$. Put $K$ equal to the maximal compact subgroup of $G(\mathbb R)$, including all components. Write $b(Z)$ for the sum of the Betti numbers of $Z$ over any fixed field.

**Theorem.** If $X\subseteq G$ is cut out by real homogeneous equations of degrees at most $D\ge1$, then
$$
 b\big(X(\mathbb R)\cap(u+K)\big)\ \le\ C D^n
 \tag{1}
$$
uniformly in $X$ and $u\in G(\mathbb R)$. The constant may also be taken uniform in a fixed finite-type algebraic family of smooth groups with fixed relative embeddings. For a nonempty $X$ one may use $D=\deg X$, summing degrees of projective closures of geometric components.

If $K$ is Zariski dense in $G$ and $n>0$, the power $n$ is sharp. There are hypersurface sections of degree parameter $D$ with at least $cD^n$ connected components of intersection with $K$ for all sufficiently large $D$. For $n\ge2$ these sections can be taken smooth and geometrically integral.

In particular, for a real abelian variety of dimension $g>0$ and its universal vector extension the sharp exponent is $2g$, even though the maximal compact subgroup has real dimension $g$. For a complex commutative algebraic group of complex dimension $n$ the bound $O(D^{2n})$ follows by restriction of scalars. No matching lower bound for complex algebraic equations is asserted.

We use a Khovanskii–Rolle argument on real algebraic charts. A useful feature is that each nonalgebraic equation has algebraic differential. Replacing one equation at a time by a critical-point condition increases degrees by a constant factor.

## 1. A count on a real chart

Use a real affine chart $U$ of $G$, open in its affine closure, with a frame $v_1,\ldots,v_n$ of invariant vector fields. Shrink when necessary so that the fields have rational coordinate formulas with nonvanishing denominators of bounded degree. We may use finitely many such charts covering the group, each described inside its closure by a bounded number of nonvanishing conditions. The bounds depend only on the ambient data. On a fixed such chart write $z$ for the affine coordinates.

Consider $n$ smooth real functions on $U(\mathbb R)$, of which $n-r$ are restrictions of polynomials of degrees at most $B\ge1$. For each of the remaining $r$ functions $f$ require all $v_i f$ to be rational in $z$ with numerator and denominator degrees at most $B$ and denominators nonzero on the chart.

**Lemma.** There are at most $C_r B^n$ common zeros where the $n$ differentials are independent. No regularity is required at other zeros.

For $r=0$ use Bézout on the complex affine closure. Every counted real point is an isolated complex zero on its smooth chart by independence. Its degree cost is at least one. This gives the bound since the ambient closure has fixed degree.

For the induction assume $r>0$. Mark one of the $r$ smooth functions $f$ and impose only the other $n-1$ equations. Take their locus $T$ where their differentials are independent. This is a smooth one-dimensional real manifold without boundary. Independence is measured by the nonvanishing of the sum of squares of all maximal minors of the differential matrix in the frame, after clearing denominators. For zero equations use the empty minor one. All these polynomials have degrees $O(B)$.

First bound the number of connected components of $T$. Multiply the minor test polynomial by the chart nonvanishing factors to obtain $g$ of degree $O(B)$, nonzero on $T$. The function
$$
 \rho(z)=\|z\|^2+g(z)^{-2}
$$
on $T$ is proper and bounded below. Indeed a bounded sequence with bounded $\rho$ has limit points in the affine closure with $g\ne0$, hence in the chart and in the independent locus. There the remaining equations are continuous. Adding any linear function leaves properness and boundedness below unchanged by the quadratic term. Choose the linear function so that the restriction to $T$ is Morse. Here and below such perturbations exist arbitrarily small by Sard's theorem, since the differentials of linear coordinates span each cotangent space. Explicitly, in the product of the manifold with the space of coefficients the differential in the manifold variable is transverse to the zero section by variation of the coefficients. Regular values of the projection of its zero set give Morse perturbations.

Each component has a minimum of the perturbed exhaustion. Critical points on $T$ are detected by appending its differential as the last row of the matrix and setting the determinant to zero. After clearing denominators this is a polynomial of degree $O(B)$. Along the smooth curve the determinant is a nonvanishing multiple of the derivative in a curve coordinate near the critical point, by independence of the preceding rows. A Morse critical point is therefore a transverse common zero for the $n-1$ original equations and this polynomial. Induction with $r-1$ bounds the number of components by $O(B^n)$.

Now choose any finite set of transverse zeros in the original problem. Perturb $f$ by an arbitrarily small linear function so it is Morse on $T$, preserving at least the selected number of zeros in disjoint neighborhoods by the implicit function theorem. The same determinant argument and induction bound its critical points on $T$ by $O(B^n)$. By Rolle's theorem the selected number is at most the number of critical points plus the number of components, by ordering the chosen zeros along each real curve. This holds for every finite selection, proving the lemma. $\square$

## 2. Compact translates as levels

The group $G(\mathbb R)$ admits a smooth surjective homomorphism
$$
 F:G(\mathbb R)\longrightarrow\mathbb R^r
$$
with kernel $K$. On the identity component this follows from the structure of connected abelian Lie groups as products of tori and real vector groups. For the extension to all components take a positive integer $m$ killing the finite component group and set $F(x)=F_0(mx)/m$ using the homomorphism on the identity component. Its kernel is compact since it is a finite union of translates of the compact kernel there. Every compact subgroup lies in it. Thus $F$ has the required property.

The differential is translation invariant and has full rank $r$, so its entries in an invariant frame are constants. This uses only the differential of a Lie group homomorphism. We need no algebraic formula for $F$ itself. Let $v_1,\ldots,v_n$ be an invariant frame adapted so the first $n-r$ fields span the kernel of $dF$. Such fields are real linear combinations of the fields of any fixed algebraic invariant frame, still of bounded chart degree independently of the coefficients.

## 3. From singular compact intersections to Morse critical points

Put $T=u+K$ and $Y=X(\mathbb R)\cap T$. Write real homogeneous defining equations as $P_j$ of degrees $d_j\le D$. In projective coordinates $z$ the function
$$
 P([z])=\sum_j \frac{P_j(z)^2}{(\sum_i z_i^2)^{d_j}}
$$
is nonnegative, smooth and rational without real poles. On $T$ its zero set is exactly $Y$. In an affine chart this is a rational function of degree $O(D)$ after bringing to the common denominator of exponent $D$.

The compact pair $(T,Y)$ admits a compatible finite triangulation. Indeed $T$ is an embedded real analytic compact submanifold by the Lie group description, and $Y$ is a closed analytic subset of it, so the subanalytic triangulation theorem applies. In particular $Y$ has a neighborhood $U_0$ in $T$ retracting onto $Y$. One can take an open star after subdivision. If $Y$ is empty (1) is immediate.

Perturb $P$ slightly by a linear combination of the functions $z_i z_j/\sum_l z_l^2$. Their joint map embeds real projective space as the orthogonal projectors onto real lines. In particular their differentials span the cotangent space of $T$. As in Section 1 the perturbation $P'$ can be taken Morse on $T$. By compactness and positivity off $Y$, for a sufficiently small perturbation there is a regular value $c$ with
$$
 Y\subseteq\{P'\le c\}\cap T\subseteq U_0 .
$$
The inclusion of $Y$ into this sublevel set is injective on homology by the retraction. The sum of the Betti numbers of the sublevel set is at most the number of critical points of $P'$ on $T$ by the Morse cell attachment theorem.

These critical points solve the $n$ equations
$$
 F(x)-F(u)=0,\qquad v_i P'(x)=0\quad(1\le i\le n-r).
$$
Their differentials are independent since $F$ has full rank and the Hessian of $P'|_T$ at a critical point is nondegenerate. Clearing the nonzero denominators in the last $n-r$ equations makes them polynomials of degree $O(D)$ in each chart. Thus Section 1 proves (1).

All bounds above use only the dimensions, degrees of affine closures, chart polynomials, and degrees of rational formulas for invariant frames. In a fixed finite-type family these are bounded by choosing finitely many algebraic charts on the family and frames on base pieces. Relative invariant fields come from a frame at the identity by the group law. On locally closed affine charts their coordinate functions are regular, with bounded rational descriptions after passing to a finite open cover. Ambient fibre degrees are bounded by Bézout using fixed equations on the charts. No uniform bounds on coefficients or on the size of the Lie periods are used.

For the degree formulation, a projective variety of degree $D$ is set-theoretically cut out by forms of degree at most $D$. Indeed for each irreducible component and a point outside it, project the component to a hypersurface separating the point from it, using a general centre whose span with the point misses the component. Its degree is at most the component degree. Multiply the pulled-back equations over components, and use a finite basis of the resulting forms. For a real variety take real and imaginary parts. For the claimed complex version use the real form of $G\times\overline G$ given by conjugation exchanging factors, in a Segre embedding. The real group of points is $G(\mathbb C)$. Equations on either factor give equations of comparable degree on the product, by multiplying by all monomials of complementary bidegree on the other factor and taking real and imaginary parts.

## 4. Sharpness by interpolation on a dense compact subgroup

Assume $K$ Zariski dense and $n>0$. Put $m=\dim_{\mathbb R}K$, necessarily positive since $K$ has finitely many components. In an affine chart dense on $G$ the space of real polynomials of degree at most $e$, restricted to $G$, has dimension $b_e\gg e^n$ for large $e$ by the Hilbert polynomial. Evaluations at points of $K$ in this chart span the dual by Zariski density. Select $b_e$ such points $x_j$ with independent evaluations and corresponding interpolation polynomials $p_j$ of degree at most $e$, with $p_j(x_i)$ equal to the Kronecker delta.

At each $x_j$ choose $m$ affine linear forms $\ell_{j1},\ldots,\ell_{jm}$ vanishing there with differentials forming a basis on the tangent space of $K$. Set
$$
 f_i=\sum_j p_j^2\ell_{ji},\qquad P=\sum_{i=1}^m f_i^2 .
$$
At $x_j$ the map $(f_1,\ldots,f_m)$ restricted to $K$ vanishes and has invertible derivative, since the other summands vanish to second order. Thus each $x_j$ has a small closed coordinate ball in $K$ on whose boundary $P>0$, and the balls may be taken disjoint. For a single sufficiently small $\epsilon>0$, the polynomial $P-\epsilon$ is negative at all centres and positive on all boundaries. Its zero set on $K$ therefore has at least one connected component inside each ball, a property retained by every sufficiently small perturbation of the coefficients.

Take $e=\lfloor(D-2)/4\rfloor$, so $\deg P\le4e+2\le D$. Homogenize $P-\epsilon$ to degree $D$ and allow small perturbations among all real forms of that degree, using the same affine chart on the selected balls. If $n\ge2$, Bertini for this very ample system gives smooth geometrically integral sections on a Zariski open, which intersects the indicated real open. This proves sharpness.

For a real universal vector extension $G=E(A)$ the compact subgroup projects onto $A(\mathbb R)$, by projection of the complex periods and conjugation, as in [Algebraic closures of maximal compact intersections, Section 2](CompactClosures.md). This is Zariski dense in $A$ because it contains the real smooth identity. The Zariski closure of $K$ is an algebraic subgroup whose identity component must therefore surject onto $A$. The smallest such connected subgroup of $E(A)$ is the entire group by universality, as recalled in [Formal directions, Section 1](FormalDirections.md). This proves the asserted application. $\square$

### Context

For the Rolle method compare [Bates and Sottile](https://arxiv.org/abs/0908.4579). The compact intersection problem is related to [Jones and Schmidt](https://arxiv.org/abs/1801.04236) and to subgroup directions in [the universal mixed question in the anonymous project *gln*](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ZilberPink/UniversalFamily/Statement.lean). The result bounds topology on the compact translate. It does not estimate arithmetic points by their heights. These proofs are informal.
