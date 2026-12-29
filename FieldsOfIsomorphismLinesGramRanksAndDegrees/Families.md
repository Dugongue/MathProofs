# Projective schemes as spaces of planes, contracted fibers and embedded curves

The first construction works over $\mathbf Z$ and after every change of base. A smooth projective bundle realizes an arbitrary projective scheme as its entire space of maximal planes. The same equations produce a birational contraction and prescribe the locus of largest tangent dimension on the target. The last construction gives arbitrary affine singularities on Hilbert schemes of smooth curves with the ambient dimension fixed.

## 1. All primes at once

Take a base scheme $B$ and
$$
W=V(f_0,\ldots,f_{r-1})\subset\mathbf P^n_B
$$
with a finite list of forms of one degree $d\ge1$, and $r\ge1$. For a projective scheme over a Noetherian affine base such a presentation is always available. Multiply generators of lower degrees by all monomials needed to reach a common degree, which does not change the ideal sheaf they generate. Fix $k\ge1$ and $D_0\ge1$.

**Theorem 1.** There is a smooth projective $B$-scheme $X$, of relative dimension $n+2k$, embedded in projective space, with
$$
F_j(X/B)=W\times_B\operatorname{Gr}_B(j+1,k+1)
\quad (1\le j\le k),\qquad F_j(X/B)=\varnothing\quad (j>k).
$$
Here $F_j$ denotes the relative Fano scheme of projective $j$-planes. The universal family of $k$-planes maps by a closed immersion $W\times_B\mathbf P^k_B\hookrightarrow X$. For all $g,b\ge0$ and $1\le e\le D_0$,
$$
\overline{\mathcal M}_{g,b}(X/B,e)
\simeq W\times_B \overline{\mathcal M}_{g,b}(\mathbf P^k_B/B,e).
$$
The descriptions are functorial, including over nonreduced bases. Every fiber of $X$ over a field is rational. In particular for $k=1$ a projective scheme in $\mathbf P^n_{\mathbf Z}$ is the full scheme of lines on a smooth projective $\mathbf Z$-scheme of relative dimension $n+2$.

### Construction

Write $x=(x_0,\ldots,x_k)$ and $z=(z_0,\ldots,z_n)$ on $U=\mathbf P^k_B\times_B\mathbf P^n_B$. Write $\nu_d(z)$ for the vector of all degree-$d$ monomials, and use $f_i$ also for the linear functional on this coordinate space evaluating to $f_i(z)$. Take sublines throughout. Consider
$$
\mathcal O_U(-1,0)^{r+k}\oplus\mathcal O_U(0,-d)
\longrightarrow\mathcal O_U^r,\qquad
(w,\lambda)\longmapsto
\left(\sum_{j=0}^k x_j w_{i+j}+\lambda f_i(z)\right)_{0\le i<r}.
$$
The first summand already surjects. At any geometric point its transpose is multiplication of polynomials of degree less than $r$ by the nonzero polynomial $\sum_j x_j t^j$. Thus the kernel $E$ is locally free of rank $k+1$, and $X=\mathbf P_U(E)$ is smooth and projective over $B$. This also proves the dimension and rationality statements.

Embed the source bundle into a trivial bundle using $x$ in each of the first $r+k$ slots and $\nu_d(z)$ in the last. The resulting embedding in $U\times\mathbf P^M_B$ has last coordinates $[C:D]$ where $C$ is an $(r+k)$ by $(k+1)$ matrix with rows indexed from $0$ and $D$ is a vector of monomial coordinates. The equations say that each row of $C$ lies in the line $x$, that $D$ lies in the line $\nu_d(z)$, and that
$$
\sum_{j=0}^k C_{i+j,j}+\langle f_i,D\rangle=0
\qquad(0\le i<r).
$$
Use the Segre–Veronese embedding of the three factors with weights $(1,L,L)$ where $L>D_0$. This specifies the polarization.

### Why the comparisons hold as functors

On a geometric positive-dimensional linear space in $X$, the degrees of the three projections on a line must be $(1,0,0)$, since the weighted sum is one and each degree is nonnegative. The first projection is consequently linear and embeds the plane. For a connected nodal curve of positive weighted degree at most $D_0$, the last two projections have degree zero on every component, hence are constant. The first projection has positive degree.

In families the constant projections descend to the test scheme. Indeed for the projective bundle of a family of planes, or a proper flat family of connected nodal curves, the direct image of the structure sheaf is the structure sheaf universally. Around any base point each fiberwise constant projection lands in an affine coordinate chart, and by properness this persists over a neighborhood. Descent follows by applying the direct image statement to the coordinate functions.

Work locally where the constant projective vector $[C:D]$ is represented by functions. On each geometric fiber choose two points in the smooth locus with distinct first images. Such choices lift locally over a smooth cover of the test scheme, and the two image lines span a rank-two subbundle on the open set of independence. Every constant row of $C$ belongs to both lines, so vanishes. This proves $C=0$ over the whole test scheme by descent. Thus $[C:D]=[0:\nu_d(z)]$ and the remaining equations say exactly $f_i(z)=0$ for all $i$.

Conversely every such $z$ and every plane or map to $\mathbf P^k$ give the required plane or map in $X$. In the plane case the projection identifies the family with a family of linear subspaces in $\mathbf P^k$. Indeed the weight-one factor on a relative linear space is its relative $\mathcal O(1)$ up to a base twist. Its defining linear forms span fiberwise and therefore give the corresponding Grassmannian morphism. In the map case the contracted components and all automorphisms are unchanged. For the maximal planes the evaluation is the graph over $\mathbf P^k\times W$ given by the displayed vector, a closed immersion. This proves the theorem.

### Consequences and limits

* For a doubled point $W=V(z_0^2)\subset\mathbf P^1_{\mathbf Z}$ the entire line scheme is nonreduced on a smooth projective threefold over $\mathbf Z$. Linear enlargement of $W$ gives any relative dimension at least three. This answers the third question in [Line schemes over finite fields](../LineSchemeUniversalityOverFiniteFields/README.md) for smooth projective schemes. The host is a projective bundle. The existence problem for smooth complete intersections over $\mathbf Z$ has additional restrictions.
* With $n,k,r,d$ fixed the additive Chow motive over a field is independent of the equations by the projective bundle formula. The integral Chow ring with its indicated bundle generators is fixed as well, since $c(E)=(1-h_x)^{r+k}(1-dh_z)$ with the hyperplane classes $h_x,h_z$. Arbitrary changes in $W$ of that format persist despite these fixed ambient invariants.
* In particular existence of a rational $k$-plane over any field, on this explicit class of hosts, is exactly existence of a rational point on an arbitrary projective input scheme. The comparison holds over all field extensions and over test rings. A reverse construction for general embedded projective targets is the usual closed incidence in the Grassmannian obtained by restricting equations to the universal plane.
* For $k=1$ the dimension bound is sharp if the universal evaluation must be a closed immersion. Over an algebraically closed field take a singular $W$ of tangent dimension $n$ at $w$, for instance a doubled hyperplane. On the corresponding line $A$, the differential of the universal evaluation gives a subbundle $T_wW\otimes\mathcal O_A\hookrightarrow N_{A/X}$, by quotienting by the tangent of the line in the universal projective bundle. In dimension at most $n+1$ rank forces equality. Then $H^1(A,N_{A/X})=0$ and the Hilbert scheme is smooth at this line by embedded deformation theory, contradicting the prescribed singularity. The Hilbert scheme for polynomial $t+1$ is the line scheme.
* For the actual construction with $k=1$, trivialize on a $z$ chart and normalize $D=\nu_d(z)$. The line has normal sequence
  $$
  0\to N_{A/X}\to\mathcal O_A^n\oplus\mathcal O_A(-1)^{r+1}
  \xrightarrow{[df_w,\ T(x)]}\mathcal O_A^r\to0 ,
  $$
  where $T(x)$ is the matrix in the construction. This follows from the defining equations in the total space of the negative summands over the chart. Thus $H^0(N)$ and $H^1(N)$ are respectively the kernel and cokernel of the input Jacobian. Redundant equations can change the latter obstruction space even with $W$ unchanged.

For comparison [Ganz, Theorem 2.1](https://hexagonmath.org/pdf/2612.00619v1#page=8) gives full line schemes on hypersurfaces over infinite fields. The host above imposes good reduction over the entire base and keeps dimension independent of the number and degree of equations. The [finite-field comparison](Sieve.md) addresses hypersurfaces separately.

## 2. A birational contraction remembering the equations

Work over a field and pad the list by zero equations so $r\ge2$. Let $Y\subset\mathbf P^n\times\mathbf P^M$ be defined by $D$ lying in the line $\nu_d(z)$, the $r$ linear equations of Section 1 and all two-row, two-column minors of $C$.

**Theorem 2.** Forgetting $x$ defines a projective birational map $\pi:X\to Y$ from the preceding smooth rational variety. The target is normal and geometrically integral, with $\pi_*\mathcal O_X=\mathcal O_Y$ and $R^i\pi_*\mathcal O_X=0$ for $i>0$. Thus in characteristic zero it has rational singularities. The closed scheme $C=0$ in $Y$ is exactly $W$ and its preimage is $W\times\mathbf P^k$. Elsewhere $\pi$ is an isomorphism. Moreover $W$ is exactly the Fitting subscheme
$$
V\!\left(\operatorname{Fitt}_{N_*-1}\Omega^1_{Y}\right),
\qquad N_*=n+(r+k)(k+1)-r ,
$$
where differentials are over the field. This is the locus where tangent dimension reaches the indicated upper bound. If $W$ is empty, so is that locus.

**Proof.** Wherever a matrix entry is nonzero its row recovers the line $x$ by the minor equations, giving the inverse morphism. Where $C=0$, $D$ is nonzero and necessarily $[D]=[\nu_d(z)]$. This gives both identifications over $W$ scheme-theoretically.

On a standard affine $z$ chart where $D\ne0$, normalize $D=\nu_d(z)$. The target now lies in the product of affine $n$-space and the affine cone of rank-at-most-one matrices. Above this chart the source is cut out on
$$
\mathbf A^n\times\operatorname{Tot}_{\mathbf P^k}
  \bigl(\mathcal O(-1)^{r+k}\bigr)
$$
by the $r$ functions $\sum_j x_j w_{i+j}+f_i(z)$. Their linear parts in the fiber variables are surjective everywhere. The functions therefore form a regular sequence. The ambient structure sheaf has vanishing higher cohomology by the affine bundle projection and vanishing for $\mathcal O(m)$ on projective space for $m\ge0$. Its global functions are the polynomial ring in the $z$ chart variables and the $C_{ij}=w_i x_j$, modulo the indicated minors. Indeed the algebra is generated by these products by its homogeneous decomposition, and swapping column assignments using minors identifies all monomials with the same row and column multisets.

The Koszul resolution has acyclic terms, each a direct sum of the structure sheaf. Taking global sections yields zero higher cohomology and in degree zero exactly the ring of the target chart. This gives the direct image statements on an affine cover. Each such ring is an integrally closed domain, being the ring of regular functions on a nonempty open of the smooth integral source. The same calculation works after field extension. The locus with $C\ne0$ is nonempty and dense in the source, since already the first summands have kernel rank $k$. The isomorphism there and the chart description give the claims about $Y$.

It remains to check the scheme structure of the tangent stratum. On the normalized chart eliminate the $r$ linear equations using the distinct entries $C_{i,0}$. This leaves $N_*$ variables. The indicated Fitting ideal is generated by the entries of the Jacobian of the remaining minors, all in $(C)$. These entries include, by linear combination, the derivatives of the minors along every constant matrix $B$ satisfying $\sum_j B_{i+j,j}=0$.

For $k\ge2$ take column $j=0$ or $1$. There are at least two row indices outside $[j,j+r-1]$. A matrix unit at either such row in column $j$ is allowed. Differentiating minors containing this unit recovers any entry outside column $j$ by choosing the auxiliary row different from its row. Using both columns gives all entries. For $k=1$, the units at $(r,0)$ and $(0,1)$ give all entries except $C_{0,0}$ and $C_{r,1}$. Use also the matrix whose two columns are both $(({-1})^i)_{i=0}^r$. It satisfies the required equations. The minors in rows $0,1$ and rows $1,r$ recover the missing entries modulo those already obtained, including in characteristic two. Thus the ideal equals $(C)$. Off this chart's type, $D=0$ forces $C\ne0$, where the target is smooth of dimension $n+2k<N_*$. This proves the Fitting assertion globally.

The theorem concerns the specified Fitting ideal. Other singular-locus ideals can impose different scheme structures.

## 3. Arbitrary affine schemes in the Hilbert scheme of a smooth threefold

**Theorem 3.** Over an algebraically closed field of characteristic different from two, every affine scheme of finite type is isomorphic to an open subscheme of the Hilbert scheme of a smooth projective threefold. All the curves in this open are smooth and connected and are copies of a single curve. Over any algebraically closed field the same assertion holds with ambient dimension four. A finite local scheme in either assertion occurs as an entire connected component.

The ambient variety varies. [Vakil, §2.7](https://arxiv.org/pdf/math/0411469#page=6) asks about the Hilbert scheme of curves in $\mathbf P^3$. The threefold below is a tower of projective bundles over a curve, so that question remains separate.

### A curve with independent products

Introduce variables for intermediate products in polynomial expressions to present the input as $r$ equations of degree at most two in $n$ affine variables. Each added variable is uniquely determined by earlier ones, giving an isomorphism of schemes. By adjoining zero variables with defining equations and padding by zero equations we may take $n,r\ge2$.

Choose a smooth connected complete intersection curve $C$ in
$\mathbf P^{n-1}\times\mathbf P^{r-1}$ cut by general divisors of bidegree $(m,m)$ for $m\ge3$. Smoothness follows by Bertini for the very ample systems. Restriction on global sections is an isomorphism for bidegrees
$(0,0),(1,0),(0,1),(1,1),(2,1)$. Indeed in the twisted Koszul resolution all terms of negative complex degree have strictly negative twists on both factors, hence cohomology only possibly in top ambient degree by Künneth. The resolution length is one less than the ambient dimension. This proves the assertion and connectedness. Put $L=\mathcal O_C(1,0)$ and $B_0=\mathcal O_C(0,1)$. Then $h^0(L)=n$, $h^0(B_0)=r$, and
$$
\operatorname{Sym}^j H^0(L)\otimes H^0(B_0)
\longrightarrow H^0(L^j B_0)
$$
is injective for $0\le j\le2$. Juxtaposition of line bundles denotes tensor product.

Starting with $B_0$, add one point at a time to the divisor of the line bundle until $H^1$ vanishes, preserving $H^0$. At each step with $H^1(B')\ne0$, choose a point where some section of $K_C(B')^{-1}$ is nonzero. Serre duality drops $h^1$ by one and Riemann–Roch keeps $h^0$ unchanged. For the resulting $B$ the same multiplication maps are injective, by inclusion from $B_0$. Put $Y_0=K_C B^{-1}$. Then $H^0(Y_0)=0$ and $H^1(Y_0)=H^0(B)^\vee$ has dimension $r$.

### The obstruction is the prescribed system

Identify the variables with coordinates of $x\in H^0(L)$ and the equations with the coordinates of a polynomial map $F:H^0(L)\to H^1(Y_0)$. There are classes $e_j\in H^1(Y_0 L^{-j})$ such that
$$
F(x)=e_0+e_1 x+e_2 x^2 .
$$
Indeed the dual of the preceding injective multiplication map surjects, by Serre duality, onto the $H^1(Y_0)$-valued linear forms on $\operatorname{Sym}^j H^0(L)$. Diagonal evaluation gives all homogeneous polynomials of degree $j\le2$ because $2$ is invertible.

Let $p:S=\mathbf P_C(\mathcal O\oplus L)\to C$ with tautological coordinates $[a:x]$. Here $a$ is a section of $\mathcal O_S(1)$ and $x$ of $\mathcal O_S(1)p^*L$. Form
$$
e=\sum_{j=0}^2 (p^*e_j)a^{2-j}x^j\in
H^1(S,\mathcal O_S(2)p^*Y_0).
$$
Use its extension $0\to\mathcal O_S(2)p^*Y_0\to E'\to\mathcal O_S\to0$. The desired threefold is $X'=\mathbf P_S(E')$. Consider sections of $X'\to C$ with image in the open where $a\ne0$ and the subline maps isomorphically to the quotient $\mathcal O_S$.

On any affine test scheme $T$ over the field, a section of the first stage in that chart is $x\in H^0(L)\otimes\mathcal O(T)$. A lift is exactly a splitting of the pulled-back extension. Its obstruction in $H^1(Y_0)\otimes\mathcal O(T)$ is $F(x)$, and uniqueness follows from $H^0(Y_0)=0$. These cohomology identities follow from flat base change over the ground field. Thus the section functor is exactly the prescribed affine scheme, including nilpotent test rings.

These sections form an open in the Hilbert scheme. For a flat projective family of embedded curves, the locus where projection to the fixed curve is an isomorphism is open. Near such a fiber, properness first removes the image in the base of the non-quasi-finite locus. The map is then finite. For the map from the structure sheaf of the target to the finite pushforward, the cokernel vanishes near the fiber by Nakayama and properness. The kernel then commutes with restriction to that fiber by flatness over the base of the finite pushforward. Applying the same argument to the kernel gives the isomorphism. Avoidance of the chart boundary is also open by properness. All sections have a common Hilbert polynomial for an ample polarization obtained by successive relative twists and a sufficiently positive base twist, since both tautological lines restrict trivially. A finite local input gives a connected open that is proper over the field, hence closed in the separated Hilbert scheme.

### Removing the restriction on characteristic

Use two copies of the affine variables, $x$ and $y$, with additional equations $x_i-y_i=0$. Replace every quadratic term $x_i x_j$ by $x_i y_j$. Count all equations in the new $r$. Use a smooth complete intersection curve in
$\mathbf P^{n-1}\times\mathbf P^{n-1}\times\mathbf P^{r-1}$ of sufficiently large equal multidegrees, with restricted line bundles $L_1,L_2,B_0$. The same Koszul proof and addition of points give injectivity of
$$
H^0(L_1^i)\otimes H^0(L_2^j)\otimes H^0(B)
\longrightarrow H^0(L_1^i L_2^j B)
\qquad (0\le i,j\le1).
$$
Duality now prescribes constant, linear and bilinear terms without diagonal evaluation. On $\mathbf P_C(\mathcal O\oplus L_1\oplus L_2)$ use the terms $a^{2-i-j}x^i y^j$ with these classes. The same rank-two extension and section argument gives a smooth projective fourfold in every characteristic.
