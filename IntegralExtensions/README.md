# Normal extension schemes with prescribed arithmetic at every dimension

## Theorem

Let $B$ be a projective scheme over $\mathbb Q$ and let $Y_1,\ldots,Y_n$ be projective schemes over $B$, with $n\ge1$. Fix $q\ge3$. There is a single smooth rational Fano cubic $C$ over $\mathbb Q$ and a closed immersion $b\mapsto L_b$ of $B$ into a scheme of projective linear spaces on $C$. Let $I_k(b)$ be the full scheme of linear spaces on $C$ containing $L_b$ and having dimension $\dim L_b+k$.

1. For any ordered field $E$ and $b\in B(E)$,
$$
 I_k(b)(E)\ne\varnothing\quad\Longleftrightarrow\quad
 Y_i(b)(E)\ne\varnothing\ \text{for some }i\ge k.
$$
   Here $1\le k\le n$. No larger extensions exist geometrically. In particular any decreasing sequence of point-existence tests can be used directly.
2. On an open of $B$ containing all points over ordered fields, the $I_k$ are flat with geometrically integral normal local complete intersection fibres. The singular locus of each geometric fibre has codimension at least $q$. The anticanonical bundle is globally generated and big, and ample when $k=n$.
3. These geometric fibres are étale simply connected. For every number field $K$ and parameter over $K$ in this open, the Brauer group of each fibre consists of constant classes. Its entire adelic set survives étale Brauer–Manin descent.
4. All points over ordered fields lie in the singular loci. In a variant retaining the exact rational tests, every level has index one and everywhere local points at every rational parameter. These two properties persist under extension of the ground number field at such a parameter.

These claims concern the given schemes. No conjectural height inequality is used.

## 1. A matrix of forms

Place the $Y_i$ in disjoint coordinate blocks of a common projective space $\mathbb P(x)$ over $B$, and put $T_i=\coprod_{\ell\ge i}Y_\ell$. Fix a projective embedding of $B$ with coordinates $b$. Choose equations $f_{i\lambda}(b,x)$ defining $T_i$ of common bidegree $(e,d)$ with $e,d\ge1$. Indeed one may multiply each of finitely many bihomogeneous generators by all monomials of complementary bidegree. On each standard chart one of these multipliers is a unit after trivialization. Set
$$
 h_i=\sum_\lambda f_{i\lambda}^2,\qquad
 \rho(b)=\sum_\nu b_\nu^{2e}.
$$
We will use the open $\rho\ne0$.

Choose a rational basis $B_1,\ldots,B_{n^2}$ of the full matrix space with positive definite symmetric parts. Such matrices form a nonempty real open, so one can select rational elements successively outside the span of the previous choices. Introduce blocks $U_\alpha$ of $R$ variables each. Write $\mathbb P^N=\mathbb P(x,U)$ and set
$$
 A=\operatorname{diag}(h_1,\ldots,h_n)+
 \rho(b)\sum_{\alpha=1}^{n^2} B_\alpha
              \sum_{r=1}^R U_{\alpha r}^{2d}.
$$
Choose $R$ large enough that $R-n^2\ge q$, $N>2n^2+4$ and $N+1>2dn^2$. On $\mathbb P^N\times\operatorname{Gr}(k,n)$ over $B$ define
$$
 J_k=\{(p,W): A(b,p)W=0\}
$$
by restricting the matrix to the tautological rank-$k$ subbundle.

Over an ordered field, a nonzero $w\in W$ satisfies $w^{\mathsf T}Aw=0$. Positive definiteness persists by the rational principal minor criterion. Hence $U=0$ and $h_i=0$ whenever $w_i\ne0$. At $U=0$ the matrix is diagonal and the vanishing indices are an initial segment by nesting. Thus a $k$-space exists exactly on $T_k$, proving the required point test for $J_k$. At every such point the derivative of the equations has a relation. For a local section of the tautological bundle taking value $w$, differentiate the corresponding equation and pair with $w^{\mathsf T}$. The term from varying the section vanishes since $w^{\mathsf T}A=0$. The remaining term $w^{\mathsf T}(dA)w$ vanishes since the relevant squares vanish and $U=0$. This is a nonzero linear functional on the equation space. The expected codimension established next proves singularity.

## 2. Geometry of the incidence

Fix a geometric $b$ with $\rho(b)\ne0$ and a geometric $W$. The equations in $\mathbb P^N$ number $c=nk$. Whenever each block $U_\alpha$ has a nonzero coordinate, differentiation in these coordinates spans the full matrix space, hence surjects onto $\operatorname{Hom}(W,\mathbb A^n)$. This calculation in the affine cone gives the same rank projectively by homogeneity on the zero set. The exceptional set is contained in the union of the coordinate spaces $U_\alpha=0$, each of codimension $R$.

Every component has dimension at least $N-c$ by the height theorem, and the intersection is nonempty by projective dimension. No component lies in the exceptional set. Hence all have dimension $N-c$, and the equations form a regular sequence locally along the intersection. Its singular set has codimension at least $R-c$. The complete intersection is Cohen–Macaulay, so Serre's criterion gives normality. Any two components would meet by projective dimension since $N>2c$, contradicting normality. Thus each such fibre is geometrically integral.

The fibrewise regular sequence criterion for flatness gives flatness over the product of the base open with the Grassmannian, even if the base is nonreduced. Indeed the ambient projective bundle is flat, and one applies the local flatness criterion successively to equations regular on the fibre. At fixed geometric $b$, the total space over the Grassmannian is a complete intersection locally of codimension $c$, with singularities confined to the same exceptional set of relative ambient codimension $R$. It is normal by the same argument and connected by proper surjectivity with connected fibres over the connected Grassmannian. Thus it is integral.

Write $\mathcal O(a,t)$ using the hyperplane and Plücker classes. The equation bundle at fixed $b$ is the tensor product of $\mathcal O(2d,0)$ with the direct sum of $n$ copies of the dual tautological bundle. Its determinant has Plücker exponent $n$, cancelling the canonical exponent $-n$ of the Grassmannian. Adjunction gives
$$
 \omega_{J_k(b)}=\mathcal O(2dnk-N-1,0)|_{J_k(b)}.
$$
Projecting to $\mathbb P^N$ gives a birational map onto the reduced locus of corank at least $k$. Indeed matrices of corank exactly $k$ occur since at $x=0$ the power sums can supply arbitrary matrix coefficients over an algebraic closure, with nonzero auxiliary coordinates even for the zero matrix by cancellation. On that open the kernel gives the inverse. Thus the first hyperplane class is big and globally generated. For $k=n$ the Grassmannian is a point.

## 3. All linear extensions on the same cubic

Take $V=J_1$ and use the Segre–Veronese embedding of $\mathbb P^N\times\mathbb P^{n-1}$ of bidegree $(a,1)$ with $a\ge\max(2,d)$. In this precise embedding $V$ is relatively cut out by quadrics. Indeed the equations $A(b,p)w=0$ have bidegree $(2d,1)$ in the two factors. Multiply them by all monomials of bidegree $(2a-2d,1)$. The resulting equations recover the ideal on charts, and every monomial of bidegree $(2a,2)$ is a product of two embedding coordinates. The ambient product itself is cut out by the Segre minors and the Veronese quadrics imposed on each column. On a chart with one nonzero column the minors express every column as a multiple of it. The quadrics on that column give the Veronese scheme, as also follows on its pure-power charts by swapping factors in monomials. These charts cover because on a field-valued point repeated factor swaps express a power of each coordinate as a product of pure-power coordinates. Equalize the base degrees of all equations by multiplying by complementary base monomials.

Use [the simultaneous cubic construction](../LinesAndFieldsOnCubics/Simultaneous.md), with preliminary relative Veronese degree one. Its quotient coordinates identify the one-step extension scheme with $V$ in this embedding, linearly in its ambient space. In particular extending by $k$ dimensions means giving a linear $(k-1)$-plane on $V$. Indeed on bundle charts, the cubic vanishes on the preimage of a rank-$k$ quotient subbundle precisely when the one-step equations restrict identically to that subbundle. This coefficient comparison works over rings.

On any geometric line of the embedded product the projection degrees satisfy $1=a d_1+d_2$, so $d_1=0$. Thus an entire geometric linear space has constant first projection. This holds trivially for dimension zero as well. In a family over a test scheme the first projection descends uniquely to the base of the family. Take an affine neighbourhood of a fibre image, shrink the base using properness, and use that the structure sheaf of the projective bundle pushes forward universally to the structure sheaf. With the first projection fixed the second factor is linearly embedded. A family of linear spaces in it is exactly a rank-$k$ subbundle $W$ in the trivial rank-$n$ bundle, after removing the line bundle twist from the first factor. The remaining equations say precisely $AW=0$. The converse construction from $(p,W)$ is inverse on all tests. This proves $I_k=J_k$ over $B$ scheme-theoretically and excludes larger extensions.

## 4. Finite covers and Brauer classes through the singularities

Fix a number field $K$ and $b\in B(K)$ with $\rho(b)\ne0$. Write $G=\operatorname{Gr}(k,n)$ and $\pi:J_k(b)\to G$. A geometric fibre $D$ of $\pi$ is a normal projective complete intersection of dimension $s=N-c\ge4$ with singularities of codimension at least three.

First $D$ is étale simply connected. Given a connected finite étale cover, its source is integral by normality. Cut $D$ by $s-2$ general hyperplanes to obtain a smooth complete intersection surface, avoiding the singular locus by dimension and using Bertini on the smooth part. Its inverse image in the cover is connected. Indeed at each step Bertini irreducibility applies to the pulled-back linear system on the integral source of that step, since it is base-point-free and its image has dimension at least two by finiteness. The surface is simply connected by the Lefschetz theorem for smooth complete intersections. Consequently the original cover has degree one.

Over the algebraic closure of $K$, any finite étale cover of $J_k(b)$ therefore splits on each geometric fibre of $\pi$. Its locally free algebra pushes forward to a locally free algebra of the same rank on $G$ by cohomology and base change, since $\pi$ is flat projective, the base is reduced and the dimension of fibrewise global sections is the rank. The evaluation map from its pullback is an isomorphism by the fibrewise test. The algebra downstairs is étale since it is locally free with separable geometric fibres. The Grassmannian is geometrically simply connected, so this proves geometric simple connectivity of $J_k(b)$.

For clarity, the required degree-two calculation also holds for these singular complete intersections. Let $\Lambda=\mathbb Z/l$ with $l\ge2$ over an algebraically closed field of characteristic zero. The smooth complement $O=\mathbb P^N\setminus D$ is covered by $c$ principal affine opens, all of whose nonempty finite intersections are affine. Artin affine vanishing and the Čech spectral sequence give
$$
 H^i(O,\Lambda)=0\qquad (i>N+c-1).
$$
Poincaré duality gives $H^i_c(O,\Lambda)=0$ for $i\le N-c=s$. The localization sequence then identifies $H^i(D,\Lambda)$ with $H^i(\mathbb P^N,\Lambda)$ for $i<s$. All cohomology here is étale. In particular $H^1(D,\mu_l)=0$ and $H^2(D,\mu_l)$ is freely generated over $\Lambda$ by the hyperplane class.

By proper base change over $G$ we have $\pi_*\mu_l=\mu_l$, $R^1\pi_*\mu_l=0$, and $R^2\pi_*\mu_l$ is constant with generator the global first hyperplane class modulo $l$. In the Leray spectral sequence the kernel of restriction to the last sheaf's global sections in degree two is the image of $H^2(G,\mu_l)$, and the hyperplane lifts its generator. Therefore each class in $H^2(J_k(b),\mu_l)$ is a sum of a pullback and a multiple of this hyperplane class. Kummer gives surjectivity on $l$-torsion Brauer groups from $G$. Here the Brauer group means the torsion in $H^2_{\mathrm{\acute et}}(-,\mathbb G_m)$. The smooth projective rational Grassmannian has Brauer group $\operatorname{Br} K$ by birational invariance. This proves constancy at every level.

Reciprocity makes every adelic point orthogonal to these classes. By geometric simple connectivity every torsor under a finite étale $K$-group comes from the base field, by the fundamental group exact sequence. Twisting by its field class gives a section, along which the adele lifts with Brauer orthogonality by functoriality. This proves the claimed equality of the étale Brauer–Manin set with the whole adelic set.

## 5. Local points and the real limitation

For the variant, adjoin to $Y_n$ a disjoint copy of $B\times Z$, where $Z$ is the finite reduced scheme of [the local point construction, §2](../LinesAndFieldsOnCubics/Towers.md) with degree bound one. Only its elementary construction is needed. It has points everywhere locally, no rational points and closed points of two coprime degrees. At any rational base point the copy of $Z$ maps to every $J_k$ by setting $U=0$ and taking the span of the first $k$ coordinate vectors. Indeed all the defining $f_{i\lambda}$ vanish on that copy, which suffices over any field. This supplies the claimed local points and a zero-cycle of degree one, also after any number-field extension by base change. The ordered-field criterion in this variant uses the enlarged $Y_n$, leaving the answers over $\mathbb Q$ unchanged.

Finally every real point is singular by §1. In fact **every smooth proper resolution of such a real fibre has empty real locus**. A real point of a smooth integral real variety would make its real points Zariski dense by local coordinates. Some point would therefore lie over the dense smooth open where the birational map is an isomorphism, contradicting §1. Thus the adelic statements for the singular schemes give no such assertion for smooth proper models.

## 6. Exact field criterion on the smooth locus and on resolutions

Enlarging $R$ once in §1 gives the following additional conclusion. For every number field $K$ and every $b\in B(K)$ with $\rho(b)\ne0$, each of the following conditions is equivalent to $K$ having **no real embedding**.

* The smooth locus of $I_k(b)$ has a $K$-point.
* A smooth proper resolution of $I_k(b)$ has a $K$-point.
* Every smooth proper resolution of $I_k(b)$ has a $K$-point.

There are smooth points over every finite completion, and one may choose the extensions simultaneously as a flag over any of the indicated fields. At rational parameters, every smooth proper resolution has index and minimum point degree exactly two. The same quadratic field $\mathbb Q(i)$ works at all levels and for all rational parameters.

Here is a uniform argument. For the chosen degree $d$ there are rational linear forms $\ell_r$ in five variables and a positive integer $M$ with
$$
 M(X_1^2+\cdots+X_5^2)^d=\sum_{r=1}^{R}\ell_r(X)^{2d}.
$$
To see this, average $(a\cdot X)^{2d}$ over the real unit sphere in $a$. Rotation invariance gives a positive multiple of the left-hand polynomial without $M$. This average is interior to the convex cone generated by the powers. Indeed their compact convex hull lies in an affine hyperplane separated from zero by integration on the unit sphere in $X$, so its cone is closed. A supporting linear functional nonnegative on those powers and vanishing on the average would vanish on every power by continuity, hence vanish identically by expanding in $a$. The radial polynomial therefore lies inside a simplex in the cone of full dimension. Express the vertices as finite positive combinations of powers and perturb the vectors to rational vectors, retaining containment in the interior. A positive combination giving the radial polynomial can now be chosen rational by density in the rational affine solution space. Clear denominators and repeat terms. Increasing $R$ further just pads the list with zero forms. The forms span the dual space since their real common kernel is zero.

The quinary sum of squares is isotropic over each finite completion by the local quadratic form theorem that every nonsingular form of dimension at least five over a finite extension of $\mathbb Q_p$ is isotropic. It is therefore isotropic over each totally imaginary number field by Hasse–Minkowski. For $\mathbb Q(i)$ take $(1,i,0,0,0)$ directly. Given a nonzero isotropic tuple $X$, set $x=0$ and take $U_{\alpha r}=\ell_r(X)$ for every $\alpha$. Then $A=0$ and every auxiliary block is nonzero. Section 2 gives smoothness at this point for every $W$. The standard flag gives the asserted compatibility through §3.

Lang–Nishimura transfers a smooth point to every proper birational model. Conversely a real embedding is excluded by §5, also for each smooth proper model. Finally every number field of odd degree has a real embedding, so all closed points on each smooth proper resolution at a rational parameter have even degree. The quadratic point just constructed proves both degree assertions. In the index-one variant this gives an index change from one to two under resolution.
