# Every projective scheme over an infinite field occurs as the scheme of 3-planes on a smooth Fano complete intersection of quadrics

A single periodic linearized vacuum mode may extend through second order. One can also ask which independent modes extend **together**, including all mixed terms. The resulting geometry can be arbitrary even when the space of individual directions is smooth.

The algebraic result is unconditional. Every projective scheme over an infinite field is the entire scheme of projective $3$-planes on a smooth Fano complete intersection of quadrics of arbitrarily large index. Two marked points can vary independently on this same variety, with the family of $3$-planes containing both prescribed by any projective family over the product of their parameter spaces. There are no larger planes. Dimension three is minimal for universality among smooth Fano complete intersections of quadrics. For projective $2$-planes we give an exact criterion for finite schemes. A second construction allows three marks and one direction left to choose.

For vacuum collapse the application depends on the realization theorem of OpenAI, [*Vacuum gravitational collapse IV. Stabilization by focused gravitational waves*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Vacuum-gravitational-collapse-IV-Stabilization-by-focused-gravitational-waves-December-30-2026/paper.pdf), December 30, 2026, abbreviated IV. It concerns periodic jets through degree two. Higher orders and convergence to a family of exact periodic metrics are outside the assertion.

The construction draws on the scheme-of-lines and moving-mark problems in [*Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface*](https://hexagonmath.org/pdf/2612.00619v1), Theorems 2.1 and 8.1. Here all defining equations have degree two. The key is to control planes leaving a fixed subspace and infinitesimal motions out of that subspace by the same rank estimate. This permits the ambient variety to have ample anticanonical bundle.

## 1. Statement

Let $K$ be an infinite field. Write $F_{k-1}(Z)$ for the scheme of projective $(k-1)$-planes on an embedded projective scheme $Z\subset\mathbf P(V)$. We use lines in $V$ as points of $\mathbf P(V)$. On a test scheme a plane is a rank-$k$ subbundle with locally free quotient. For a list of quadrics the equations on a Grassmannian chart are all coefficients of their restrictions to that subbundle.

**Theorem 1.** Fix $k\ge2$. For projective $K$-schemes $B_1,\ldots,B_{k-2}$ let $B$ be their product, taken to be $\operatorname{Spec}K$ for an empty list. Given any projective morphism $\pi:X\to B$, one can choose a smooth geometrically integral complete intersection of quadrics $Z\subset\mathbf P(V)$ and closed embeddings $e_i:B_i\hookrightarrow Z$ with the following properties.

1. All marked points $e_i(b_i)$ are independent and their span is contained in $Z$, in families.
2. There is an isomorphism $F_{k-1}(Z)\simeq X$. The incidence scheme over $B$ of planes containing all the marks is the graph of $\pi$ under this identification. In particular its formation recovers $X\to B$ after every base change, including through nonreduced schemes.
3. There is no geometric projective $k$-plane on $Z$.
4. For some fixed $r$ and every sufficiently large integer $h$ one can take $\dim V=(k+1)h$ with $2h+r$ quadrics. For $k\ge4$ this gives smooth Fano varieties of unbounded index.

**Theorem 2.** With $k-1$ marked factors in place of $k-2$, one can still require properties 1, 3 and 4 and realize $X\to B$ as the full incidence scheme of planes containing all the marks. In this version the assertion about the scheme is made with the marks imposed. Every geometric $(k-1)$-plane on $Z$ contains a unique such tuple.

For example, take $k=4$, two marked factors equal to a point, and $X=\operatorname{Spec}K[z]/(z^m)$ for any $m\ge1$. There is a unique geometric $3$-plane, with scheme length $m$, on a smooth Fano complete intersection of quadrics. The plane and the two points can all be defined over $K$.

## 2. A quadratic model with marked points

Use $l=k-2$ in Theorem 1 and $l=k-1$ in Theorem 2. Embed each $B_i$ in projective space and $X$ as a closed subscheme of $B\times\mathbf P^N$. Let $D\ge2$ be sufficiently large. Embed each $B_i$ by the degree-$D$ Veronese in $\mathbf P(A_i)$, and $X$ by the degree-$D$ Veronese of the Segre embedding of the whole product of ambient spaces. For $X$ we use coordinates in

$$
\mathbf P(C),\qquad C=A_1\otimes\cdots\otimes A_l\otimes A_0,
$$

where $A_0$ is the coordinate vector space for the degree-$D$ Veronese of $\mathbf P^N$. These coordinates give the same embedding after deleting repeated monomials. Each product of monomials of degree $D$ in the respective factors is obtained by multiplying $D$ Segre coordinates.

These images are cut out scheme-theoretically by quadrics. Here are details valid over an arbitrary field. For a closed subscheme of projective space take $D$ at least the degrees of homogeneous generators of its ideal. The Veronese relations are generated by quadratic exchanges between pairs of monomials. Indeed two products with the same total monomial differ by redistributing the letters among equal-sized groups, and transpositions suffice. Grouping terms with the same image gives generation of the kernel. Multiply each defining polynomial by all monomials bringing it to degree $D$. The resulting linear equations in Veronese coordinates generate the needed ideal sheaf, as one sees on each coordinate patch by using a power of its unit coordinate. Replace each linear equation by all of its products with the new coordinates, preserving the ideal sheaf. Restricting the equations to the linear space obtained by identifying repeated coordinates gives the claim for $C$. None of the embedded schemes contains a geometric line, since an embedded line would have hyperplane degree one divisible by $D$.

Put $s=k-l$, so $s=2$ or $1$, and let

$$
W=A_1\oplus\cdots\oplus A_l\oplus C^{\oplus s}.
$$

Write its entries as $a_i,c_j$. Impose the following quadrics in $\mathbf P(W)$ to define $Y$.

* On each entry impose its own cone equations just described, for $B_i$ or $X$.
* If $s=2$, impose $c_1\wedge c_2=0$.
* For each $i,j$, regard $c_j$ as a matrix with columns in $A_i$ by separating its $i$th tensor factor. Impose $a_i\wedge v=0$ for every such column $v$.

Take the marks in their individual summands. Their whole span satisfies the equations. Over an algebraic closure, every vector subspace of this cone projects with rank at most one to each summand, since the corresponding projective image is contained in a scheme with no line. Thus the subspace has dimension at most $k$. In dimension $k$ it equals the direct sum of the projected lines. The wedge conditions then say precisely that the $C$ entries represent the same $x\in X$ and each $A_i$ entry represents its image in $B_i$.

### The full plane scheme for two copies of the last summand

Suppose $s=2$. We check the argument over local rings to retain infinitesimal structure. For a family of $k$-subspaces, at any residue point the preceding geometric description permits the following choice of independent linear coordinates on the subbundle. Choose one coordinate $t_i$ in each $a_i$ and the same coordinate position $u,v$ in $c_1,c_2$ respectively, nonvanishing on the corresponding projected lines. The determinant is a unit locally.

For any position in $C$, write the two entries there as linear forms $L_1,L_2$ in these variables. The wedge equations give $uL_2=vL_1$. Coefficient comparison in a polynomial ring over any base gives $L_1=\alpha u$, $L_2=\alpha v$ with a common scalar. Thus $c_1=u c$, $c_2=v c$ for a vector $c$ with a unit entry. The equations on $c_1$ put $[c]$ in $X$ scheme-theoretically by taking coefficients of $u^2$.

For each $i$ a column of $c$ in the $i$th flattening has a unit in the position chosen for $t_i$. This follows from the product embedding at the residue point. Normalize that column to $b_i$ with chosen entry one. It represents the projection of $[c]$ to $B_i$ by the Segre formula, valid also over local rings. The mixed equations give $u(a_i\wedge b_i)=0$ identically, hence $a_i=t_i b_i$. This recovers the entire subbundle from $[c]$. Conversely the direct sum of the projected tautological lines and two copies of the tautological line of $X$ gives this subbundle. These inverse constructions glue, since the recovered line is the projected image in the first copy of $C$.

The condition of containing another marked line in $A_i$ is equality with this projected line. Scheme-theoretically this is the diagonal condition in the corresponding projective space, pulled back by the closed embedding of $B_i$. Thus the incidence scheme is the graph asserted in Theorem 1.

### One copy with all marks imposed

If $s=1$, require the plane to contain the direct sum $L$ of the $k-1$ marked lines. Locally choose a generator of the quotient by $L$ and subtract multiples of the marks to give it zero in each chosen unit position of $A_i$. Its $C$ component $c$ has a unit entry by the geometric description. Denote its remaining $A_i$ components by $a'_i$. In coordinates on the plane we have $a_i=t_i b_i+u a'_i$ and $c_1=u c$, with $b_i$ the normalized mark. The coefficient of $u^2$ in the cone equations gives $[c]\in X$. For each column $v$ of $c$, the mixed coefficients give

$$
b_i\wedge v=0,\qquad a'_i\wedge v=0.
$$

A column with unit entry in the marked position shows first that $[c]$ projects to the prescribed mark and then that $a'_i=0$. This gives mutually inverse constructions over $B$ as before. Imposing the marks has eliminated any infinitesimal tilt of a marked vector into the last summand.

## 3. Preserving a whole Grassmannian by quadrics

The following stronger construction works before any equations of $Y$ are imposed. Enlarge $W$ if necessary to have dimension $n\ge k$, adding equations that force the new coordinates to vanish by multiplying them with all coordinates. Take $V=W\oplus P$, with

$$
d=\dim V=(k+1)h,\qquad p=\dim P=d-n,
$$

for sufficiently large $h$. Let $\mathcal L$ be the vector space of all quadratic forms on $V$ vanishing on $W$. Take $2h$ general members of $\mathcal L$, cutting out $Z_0$.

**Lemma.** The equality $F_{k-1}(Z_0)=\operatorname{Gr}(k,W)$ holds as closed subschemes of $\operatorname{Gr}(k,V)$.

**Proof.** Work over an algebraic closure for the dimension estimates. For a $k$-space $U\subset V$ with projection rank $t>0$ on $P$, the dimension of its stratum is

$$
D_t=k(n-k)+t(p+k-t).
$$

Indeed choose the $(k-t)$-space in $W$, the $t$-space in $P$ and a map from the latter into the quotient of $W$ by the former. Restriction of $\mathcal L$ to $U$ gives the quadrics with at least one factor among $t$ independent linear forms. Its rank is

$$
c_t=\binom{k+1}{2}-\binom{k-t+1}{2}
=\frac{t(2k-t+1)}{2}.
$$

This follows by taking products of arbitrary linear forms with forms vanishing on $W$. For $1\le t\le k$,

$$
2h c_t-D_t=(k-t)(ht-n+k)+t^2>0
$$

when $h\ge n$. The incidence of such a $U$ annihilated by all the quadrics therefore projects into a proper closed subset after taking closure. This proves the assertion on geometric points.

Now at $U\subset W$ a normal tangent vector to the smaller Grassmannian is a map $T:U\to P$. If its rank is $t>0$, the first variation of the restriction of a form in $\mathcal L$ in this direction uses just the mixed $W,P$ terms. For a product $\ell(w)m(p')$ the variation is $\ell|_U\,(m\circ T)$. Again the rank as the form varies is $c_t$, including in characteristic two. Pairs $(U,[T])$ of this rank have dimension $D_t-1$, by the rank formula for matrices. The same inequality excludes every nonzero normal vector in the kernel for a general tuple.

To see why this gives equality of ideals, let $I$ be the ideal of the smaller Grassmannian and $J$ the ideal of the restriction equations. We have $J\subset I$. In a Grassmannian chart at such a point, $I$ is generated by the matrix coordinates in the $P$ direction. Injectivity on the normal space says that the equations of $J$ span $I/\mathfrak m I$ there. Nakayama's lemma gives $J=I$. There are no points left to check outside the smaller Grassmannian. Equality descends to $K$. $\square$

This proof excludes infinitesimal escape for **all** $k$-spaces in $W$ simultaneously. In particular arbitrarily singular additional equations inside $W$ will require no transversality argument of their own.

## 4. Smoothness and the Fano index

Let $q_1,\ldots,q_r$ cut out the prescribed $Y$ in $\mathbf P(W)$. Append to the $2h$ forms of the lemma the $r$ quadrics $q_i(w)+\ell_i(w,p')$, where $\ell_i\in\mathcal L$ vary independently. Denote the resulting intersection by $Z$ and the number of equations by $m=2h+r$. By the lemma,

$$
F_{k-1}(Z)=F_{k-1}(Y)
$$

as schemes, since the appended restrictions on the smaller Grassmannian are precisely those of $q_i$. Also $Z\cap\mathbf P(W)=Y$ scheme-theoretically. Any geometric projective $k$-plane in $Z$ would lie in $\mathbf P(W)$, being covered by its $(k-1)$-planes, which is impossible by Section 2.

We verify smoothness over an algebraic closure. Off $\mathbf P(W)$, elements of $\mathcal L$ span all first jets of quadrics at each point. Indeed one can multiply all linear forms by a fixed linear form vanishing on $W$ and nonzero at the point. Vanishing of all equations costs $m$ conditions, and dependence of their differentials costs a further $d-m$ by the rank of an $m$ by $(d-1)$ matrix. Their sum exceeds the ambient dimension $d-1$.

Along $\mathbf P(W)$ the derivatives in the $P$ directions alone are an arbitrary $m$ by $p$ matrix at a fixed point, by the mixed terms. Rank failure has codimension $p-m+1>n-1$ for large $h$. One can therefore require full rank everywhere on $\mathbf P(W)$ in these directions. All estimates hold on a common nonempty open set of the affine space of choices. Since $K$ is infinite it has $K$-points there.

For large $h$ the intersection has positive dimension and is nonempty by the projective dimension theorem. The Jacobian rank shows it is a smooth complete intersection of dimension $d-1-m$. It is geometrically connected by the Koszul resolution and the vanishing of intermediate cohomology of line bundles on projective space. Explicitly, for $1\le j\le m<d-1$ the terms $\mathcal O(-2j)$ have cohomology zero in degrees $j-1$ and $j$, so the global functions on the intersection over an algebraic closure are just the constants. Smoothness then implies geometric integrality. By adjunction

$$
-K_Z=(d-2m)\mathcal O_Z(1)
=\big((k-3)h-2r\big)\mathcal O_Z(1).
$$

For $k\ge4$ this is ample with divisibility tending to infinity. This proves both theorems.

**Simultaneous real forms.** For any finite list of such problems at a fixed $k$, over $\mathbb R$ one may take all the varieties $Z$ of the same dimension and multidegree, with nonempty mutually diffeomorphic real loci. Use a common $W$, padding by the coordinate equations described above, and a common list length $r$ by appending zeros. First choose all $m$ equations in $\mathcal L$ so that the first $2h$ satisfy the lemma and the total intersection is smooth, by the same rank estimates with zero restrictions. Its real locus contains $\mathbf P(W)(\mathbb R)$. Then add to the last $r$ equations the chosen $q_i$ multiplied by a common nonzero real scalar sufficiently close to zero. This does not change their restriction ideal. Smoothness persists on a small ball of parameters by projectivity, and the family of real loci is a proper submersion there. The fibers are diffeomorphic by lifting radial paths using a smooth horizontal distribution and integrating on the compact inverse image of each path.

**Large relative index.** The displayed adjunction formula also gives an index at least $(1-\epsilon)\dim Z$ for any prescribed $\epsilon>0$ if the dimension of the planes is allowed to vary. Indeed the ratio of the displayed coefficient to $\dim Z$ tends to $(k-3)/(k-1)$ at fixed $k$. First enlarge $k$, adding one-point marked factors as needed, then enlarge $h$.

## 5. Sharpness and the case of projective planes

The dimension $3$ of the projective spaces in the headline result is minimal for universality among smooth Fano complete intersections of quadrics. We give an exact criterion one dimension lower.

**Theorem 3.** Let $X$ be a nonempty finite scheme over an infinite field. At each geometric point over an algebraic closure $L$, write the local algebra in a minimal formal presentation

$$
L[[z_1,\ldots,z_e]]/I,\qquad I\subset(z_1,\ldots,z_e)^2,
$$

and let $\delta=\mu(I)-e$, where $\mu$ is the minimal number of generators. Then $X$ is the entire scheme of projective $2$-planes on a smooth Fano complete intersection of quadrics if and only if $\delta\le6$ at every such point. With index at least two the criterion is $\delta\le3$. In both sufficiency statements the ambient dimension may be arbitrarily large.

**Necessity.** In a smooth ambient space of dimension $N$, the defining ideal at the point needs $N+\delta$ generators. Indeed in completed coordinates one can take $N-e$ independent linear parts of equations as coordinates by the formal inverse function theorem. Eliminating them leaves a minimal presentation. Its number of generators is intrinsic, since two minimal systems of lifts of a basis of the cotangent space differ by a formal substitution with invertible linear part. The eliminated coordinates contribute exactly $N-e$ generators by reduction modulo the maximal ideal times the defining ideal. Completion preserves this count.

For $m$ quadrics on $\mathbf P^{d-1}$ the scheme of projective $(k-1)$-planes has at most $m\binom{k+1}{2}$ equations on an ambient Grassmannian of dimension $k(d-k)$. The Fano index equals $d-2m$ when a geometric line is present, by adjunction and restriction to that line. Thus for $k=3$ and index at least $i$ we have

$$
\delta\le 6m-3(d-3)\le 9-3i.
$$

For $k=2$ the analogous bound is $\delta\le 3m-2(d-2)\le (5-d)/2$. In particular the square-zero algebra $K[z_1,\ldots,z_5]/(z_1,\ldots,z_5)^2$ has $\delta=15-5=10$, impossible in either case. Its spectrum cannot itself be smooth either. Theorem 1 with $k=4$ realizes it.

**Sufficiency.** Fix $i=1$ or $2$, take $d=2m+i$ with $m$ arbitrarily large, and use the model $Y\subset\mathbf P(W)$ of Section 2 with $k=3$, $s=2$ and the marked factor equal to a point. Thus $F_2(Y)=X$ as schemes. Write $n=\dim W$, $p=d-n$ and $V=W\oplus P$ as before. This time take $m$ general quadrics with prescribed restrictions to $W$, using all the defining quadrics of $Y$ and padding the list by zeros. The smoothness argument in Section 4 applies because $p-m$ tends to infinity.

For planes outside $W$ use the same stratum dimensions $D_t$ and ranks $c_t$ as in Section 3. For $t=1,2$ the ranks are $3,5$, respectively, so $mc_t>D_t$ for large $m$ since $p=2m+O(1)$. For $t=3$ the difference is $6m-3(d-3)=9-3i>0$. Thus the support is correct.

At a geometric point $U$ of $X$ let $I_X$ be the ideal of $X$ in the local ring of $\operatorname{Gr}(3,V)$, with maximal ideal $\mathfrak m$. In a graph chart its minimal generator space $I_X/\mathfrak m I_X$ splits as the old generator space inside $\operatorname{Gr}(3,W)$ and the $3p$ new normal coordinates. Its dimension is $3(d-3)+\delta$. If the new restriction equations fail to generate this ideal, some nonzero functional on the generator space annihilates them. The functional on the normal coordinates corresponds to $T:U\to P$, which must be nonzero since the old restrictions already generate the old ideal. Fixing the functional, its vanishing on each quadric's restriction coefficients costs $c_t$ independent conditions on the mixed terms for $t=\operatorname{rank}T$, exactly as in Section 3. Indeed terms involving two normal coordinates vanish in the generator space, and terms linear in these coordinates are evaluated with the remaining coefficients at $U$.

For ranks one and two the family of such projective functionals has dimension at most $t(p+3-t)+O(1)$ since the old generator space is fixed. Again $mc_t$ exceeds this for large $m$. For rank three the dimension is at most

$$
3(d-3)+\delta-1\le6m-1
$$

by the hypothesis. This is less than $mc_3=6m$. There are only finitely many geometric support points, so general choices exclude all the functionals at once. Nakayama's lemma proves equality of the schemes. This proves Theorem 3. $\square$

**Positive-dimensional local complete intersections.** The same construction for $i=2$ realizes every projective local complete intersection $X$ as $F_2(Z)$ for a smooth Fano complete intersection of quadrics of index two. To check the one change, work over an algebraic closure on each open-and-closed part of $X$ of pure dimension $a$. Its immersion in the smooth Grassmannian is regular, so the conormal bundle has rank $3(d-3)-a$. The incidence dimension bound for projective functionals of rank three, including the choice of point, is therefore $3(d-3)-1<6m$. For ranks one and two the base dimension and old conormal rank contribute only fixed constants. This excludes the unwanted functionals simultaneously over the whole support.

**Asymptotic optimality.** For any fixed nonempty projective scheme of dimension $a$ occurring as $F_{k-1}(Z)$, the same equation count gives $k(d-k)-m\binom{k+1}{2}\le a$. Thus at fixed $k\ge4$, as the ambient dimension tends to infinity, the ratio of Fano index to $\dim Z$ has upper limit at most $(k-3)/(k-1)$. Indeed $m/d\ge2/(k+1)-O(1/d)$ and the ratio is $(d-2m)/(d-1-m)$. Theorem 1 attains the limiting ratio for every such prescribed scheme.

## 6. Periodic vacuum modes

In IV, Theorem A and §6.2.1, at the marginal parameter $\sigma=0$ the fixed-inflow exterior has a $d$-dimensional eigenspace $B_0$ at the semisimple multiplier one. All other modes contract. For an arbitrary prescribed real quadratic map $Q:B_0\to B_0$, that construction realizes $Q$ as the resonant square in chosen coordinates. One may take the splitting matrix $-I$ and a single isolated vertex in the interior request. This is a discretely self-similar vacuum setting in four spacetime dimensions with any requested finite differentiability. We use IV's regular supported modes modulo periodic gauge, holding the rim collar and the echo fixed.

By IV, Proposition 3.12 and its proof, a subspace $U$ of these modes admits a simultaneous periodic vacuum jet through degree two exactly when the polarization of $Q$ vanishes on $\operatorname{Sym}^2 U$. The mixed terms matter here. In the proof of that proposition the complementary equation for the second-order correction is invertible, while projection to the center leaves precisely the polarized quadratic coefficient. The obstruction thus gives canonical polynomial restriction equations. Their scheme means the zero scheme of these coefficients on the Grassmannian. Nilpotents record families of subspaces satisfying the obstruction equations over test rings, without asserting an existence theorem for spacetime solutions over such rings.

**Corollary.** In Theorems 1 and 2 over $\mathbb R$, $Z$ may be realized as the projective scheme of individually extendible directions, with its $(k-1)$-planes precisely the jointly extendible $k$-dimensional spaces. The marked incidences and their scheme structures persist under every positive power of the echo.

Indeed, the $m$ quadrics of Section 4 have $m<d$. Use these as the first $m$ components of $Q$ and set the remaining components to zero. Individual extendibility gives exactly $Z$. Restricting to a $k$-subspace gives exactly the coefficients defining $F_{k-1}(Z)$, and imposing containment of the marked lines gives the incidence schemes above. The complementary spectrum excludes any further roots of unity. Proposition 3.12 therefore replaces $Q$ by $jQ$ on repeating the echo $j$ times. All the coefficient ideals stay unchanged. The same proposition transports the obstruction by the linear identification of centers under the permitted gauge and coordinate changes.

For a concrete family take three marked copies of $\mathbf P^1$ with coordinates $[a_0:a_1],[b_0:b_1],[c_0:c_1]$. In their product with $\mathbf P^1_{[z_0:z_1]}$ take

$$
a_0 b_0 c_0 z_1^m=a_1 b_1 c_1 z_0^m,\qquad m\ge2\text{ even}.
$$

Use Theorem 2 with $k=4$. The three marked directions always extend together through degree two. On the chart where $a_0 b_0 c_0\ne0$, the possible fourth directions modulo the marked span are parametrized by the scheme $z^m=(a_1 b_1 c_1)/(a_0 b_0 c_0)$. There are two real completions for positive right side, none for negative right side, and one of scheme length $m$ at zero. All occur in one vacuum background. The space of individual directions remains a smooth Fano complete intersection throughout.
