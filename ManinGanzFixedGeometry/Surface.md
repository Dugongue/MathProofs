# Universal Chern numbers and deformation dimensions of retract surfaces

## 1. One ambient smooth projective variety

Let $Y$ be smooth projective. For a smooth closed surface $Z\subset Y$ write $N_Z=N_{Z/Y}$ and use the integers
$$
 a(Z)=\int_Z c_1(K_Z)c_1(N_Z),\qquad b(Z)=\int_Z c_2(N_Z).
$$
Consider all smooth surfaces of general type which are **retracts** of $Y$. Thus the inclusion must have a left inverse given by a morphism. No projection, polarization or class of the inclusion is prescribed.

The strongest form, Theorem C in §6, prescribes both Chern numbers and the local deformation dimension simultaneously by an arbitrary computably enumerable relation. We give the simpler one- and two-variable constructions first.

**Theorem A.** Given any computably enumerable $I\subseteq\mathbb N$ there is one smooth geometrically integral projective $Y/\mathbb Q$ such that
$$
 \{a(Z):Z\text{ a general-type retract surface of }Y\}
 =\{8(n+1):n\in I\}.
$$
The same equality holds over every characteristic-zero field. All these surfaces are isomorphic to the same fixed product $X$ of genus-two curves, independent even of $I$.

Over $\mathbb C$, consider the connected components of the endomorphism scheme of $Y$ containing an idempotent with smooth surface image of general type. They are smooth and irreducible, consist entirely of idempotents, and have dimensions exactly
$$
 \{d_0+4n:n\in I\}
$$
for a fixed integer $d_0$ depending on the construction. These are also the dimensions of the Hilbert scheme at the corresponding surfaces, where it is smooth. For a complete $I$ both the numerical and dimension membership problems on this single variety are computably enumerable complete.

**Theorem B.** For any computably enumerable relation $R\subseteq\mathbb N^2$ another single such $Y$ has
$$
 \{(a(Z),b(Z)):Z\text{ a general-type retract surface of }Y\}
 =
 \{(8(n+m+3),16(n+1)):(n,m)\in R\}.
$$
The two integers recover both inputs. In particular one may choose the universal relation in which $n$ belongs to the computably enumerable set with index $m$. The same smoothness assertions hold for the relevant components, with dimensions $d_0+4n+12m$.

The [earlier surface construction](https://github.com/Dugongue/MathProofs/blob/08e2e078b73bbf49aa8031c24e472a9dbd68fe8c/ManinGanzMorphismDiagrams/Rigidity.md) varies the ambient variety to ask whether a retract exists. Here we keep it fixed. We use two intersecting centres to force a projective bundle quotient to avoid a prescribed section everywhere. This leaves the vertical tangent line under exact control, both for intersection numbers and for deformations.

## 2. The base and a relative construction

Use $E=E_1$, $E'=E_4$, $C=C_1$, $D=C_4$ and $X=C\times D$, where
$$
 E_r\colon\ y^2=x^3-x+r,\qquad C_r\colon\ y^2=(x^2+2)^3-(x^2+2)+r
$$
denote the smooth completions. Write $f:C\to E$, $g:D\to E'$ for the degree-two maps $(x,y)\mapsto(x^2+2,y)$ and also for their pullbacks to $X$.

We recall the facts checked in §2 of the earlier construction. The Jacobian of $C_r$ is isogenous to the product of $E_r$ and the curve $z^2=(6+r)t^3+11t^2+6t+1$, via the two quotients given by $f$ or $g$ and by $t=x^{-2},z=y/x^3$. Their four $j$-invariants have distinct nonempty sets of odd denominator primes, respectively $\{23\},\{7,23\},\{107\},\{5,107\}$. Thus all four elliptic curves are pairwise nonisogenous and without complex multiplication. The maps $f,g$ are primitive since their degrees are two. Consequently maps $X\to E$ are precisely $c+[x]f$ with integer slope $x$ and translation $c$ in the ground field. Maps to $E'$ use $g$ in the same way. The pullback $f^*$ on degree-zero line classes is injective, since $f_*\mathcal O_C$ is the sum of the trivial line and a line of degree $-1$. Every dominant endomorphism of $X$ is an automorphism, by disjointness of the Jacobian factors and Riemann–Hurwitz. Both curves have rational points at infinity.

Let $B=X\times E^M$ with $M$ specified later. For any line bundle $T$ on $B$ form a row
$$
 \mathbb P_B(\mathcal O\oplus T)\times E'\times E
$$
in the quotient convention, with independent coordinates $u\in E'$ and $v\in E$. Designate one or both canonical quotient sections as forbidden. For each forbidden section $s$ and row coordinate $y$ take the two centres
$$
 A_s=\{y=s,\ [2]u=g\},\qquad
 B_s=\{y=s,\ [2]v=f\}.
$$
Blow up $A_s\cap B_s$ first, then the strict transforms of $A_s$ and $B_s$. The operations for distinct forbidden sections are disjoint.

All these steps are smooth over $B$ in the sense that the centres and resulting spaces are smooth over $B$. Indeed at the intersection the equations are étale locally $a=b=0$ and $a=c=0$ in relative coordinates $a,b,c$ by étaleness of multiplication by two. In the blowup of the origin in these coordinates the strict transforms are disjoint and smooth. The two original ideals become the exceptional ideal times the respective strict transform ideals, by the coordinate charts. Thus the final modification also dominates each individual blowup. Each geometric fibre remains integral, being obtained by blowups of a smooth integral fibre in proper smooth centres.

Take the fibre product over $B$ of any finite list of these modified rows, with a separate $u,v$ for each. This gives $Y$ with a smooth projective surjection $\rho:Y\to X$ with geometrically integral fibres.

**Avoidance lemma.** A section of $\rho$ must avoid every forbidden quotient everywhere after blowdown. Conversely any section before the blowups avoiding those quotients lifts uniquely.

For a section, $[2]u=g$ cuts out all $C$-slices over a nonempty finite set of $D$, since $u$ has integral slope on $g$ and twice this slope cannot equal one. Similarly $[2]v=f$ cuts out $D$-slices over a nonempty finite set of $C$. Work geometrically. The inverse image of $A_s\cap B_s$ is contained in the finite grid of intersections. It must be empty since the inverse image of the centre on a lifted map is Cartier unless it is the whole source, by the [blowup ideal property](https://stacks.math.columbia.edu/tag/01OF). Neither $A_s$ nor $B_s$ can now contain a whole one of the corresponding slices in its inverse image, since that would meet this grid with $y=s$. Each inverse image is then finite, so again empty by the individual blowups. The coincidence $y=s$ is not identically true. If nonempty it defines a divisor avoiding both a $C$-slice and a $D$-slice. Every curve in the product projects onto at least one factor, so this is impossible. This proves necessity, and the converse follows on the unmodified open.

Thus in a row forbidding both quotients the pulled-back line $T$ must be trivial and the quotient is a choice of trivialization. In a row forbidding just the quotient onto $\mathcal O$, the component from $T$ is an isomorphism onto the quotient line. Such choices are exactly maps $\mathcal O\to T$ with no restriction on zeros. In either case the allowed open is contained in the total space of $T$, with the zero section also removed in the first case.

## 3. Selecting integer solutions and recording their sizes

Use the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www-math.mit.edu/~poonen/papers/diophantine.pdf) to express $I$ or $R$ as the projection onto one or two input variables of the integer solutions of homogeneous quadratics $Q_j(x)=0$ with $x_0=1$. Use four squares for nonnegativity, including on the inputs, introduce addition and multiplication gates and homogenize with $x_0$.

Write $N$ for the number of ordinary variables excluding $x_0$ and $q$ for the number of equations. Use $M=N+q$ elliptic coordinates on $B$ consisting of the ordinary coordinates $p_i$ and one correction coordinate $w_j$ for each equation. Put $p_0=f$ and $L=\mathcal O_E([0])$. For a quadratic $Q$ use the multiplicative extension $J(Q)$ of the assignments
$$
 x_i^2\mapsto(p_i^*L)^2,\qquad
 x_i x_k\mapsto(p_i+p_k)^*L\otimes(p_i^*L)^{-1}\otimes(p_k^*L)^{-1}
 \quad(i\ne k).
$$
On the projection of a section to $B$, write $p_i=c_i+[x_i]f$. Then the class of $J(Q)$ pulls back to
$$
 f^*(L^{2Q(x)}\otimes\xi_\delta),\qquad
 \xi_\delta=\mathcal O_E([\delta]-[0]),
$$
where $\delta$ is an integral linear combination of the translations for fixed slopes. This follows from $[x]^*L\simeq L^{x^2}$, $[x]^*\xi_c\simeq\xi_{[x]c}$ and $\tau_c^*L\simeq L\otimes\xi_{-c}$ for translation $\tau_c$.

For equation $j$ include two rows forbidding both quotients, with lines
$$
 (w_j^*L)^2,\qquad
 J(Q_j)\otimes(w_j+p_0)^*L\otimes(w_j^*L)^{-1}\otimes(p_0^*L)^{-1}.
$$
The first forces slope zero for $w_j$. For constant $w_j$ the last three factors on the second line pull back to $f^*\xi_{-w_j}$. Thus the second line is trivial precisely when $Q_j(x)=0$ and $w_j=\delta_j$, by degree and injectivity of $f^*$. Every choice of the ordinary translations is allowed.

For the first input $n$ at coordinate $p_i$ take the line
$$
 H_i=(p_i+p_0)^*L\otimes(p_i^*L)^{-1}\otimes(p_0^*L)^{-1}\otimes(p_0^*L)^2.
$$
Include one row with $T_1=H_i$ forbidding only the quotient onto $\mathcal O$. Along a section $T_1$ comes from $C$ with degree $4(n+1)$, since the mixed term contributes degree $2n$ before the double cover. For Theorem B only, at the second input $m$ with coordinate $p_k$, include one more such row with $T_2=H_k\otimes\operatorname{pr}_D^*J_D$, where $J_D$ has degree four on $D$, for instance the square of the canonical line. The bidegree of this pullback is $(4(m+1),4)$.

These last rows always allow the zero element of the line, corresponding to quotient onto $T_i$. Thus every solution gives a section over $\mathbb Q$ using zero translations and trivializations in the first $2q$ rows, and every geometric section supplies a solution.

## 4. Intrinsic characterization and Chern numbers

Every dominant morphism from $Y$ to a smooth projective surface $Z$ of general type factors through $\rho$. Use the birational description of $Y$ over $X$ by a product with elliptic curves and projective lines, trivializing line bundles generically. If the dominant rational map from this product depends on one such curve factor $F$, it has nonzero derivative along $F$ at a general point in characteristic zero. Its total differential has rank two there. Slice the remaining factors by a smooth projective curve $H$ through that point with tangent giving an independent image, using general sufficiently ample hypersurfaces through the point. This gives a dominant generically finite rational map $F\times H\dashrightarrow Z$.

This is impossible. Pullback injects pluricanonical sections of $Z$ into those of $F\times H$ by the determinant of the differential on the domain of definition. Properness of the target leaves only finitely many indeterminacy points, across which sections extend by normality. On a general-type surface the dimensions grow quadratically along sufficiently divisible powers, whereas on this product they grow at most linearly by the genus of $F$. Hence the map is independent of every such factor. The original morphism consequently agrees on the two projections from $Y\times_X Y$ by density, since this fibre product is smooth integral. Faithfully flat descent gives the factorization.

Suppose $Z$ is a retract by $r:Y\to Z$, and write $i:Z\to Y$ for inclusion. Factor $r=h\rho$. Then $h(\rho i)=\mathrm{id}_Z$. Thus $\rho i$ is a closed immersion into $X$ of equal dimension and is an isomorphism. In particular the idempotent $ir$ is $j\rho$ for the section $j=i(\rho i)^{-1}$. Conversely every section gives such a retract. These arguments may be checked over an algebraic closure and descend by uniqueness.

For a section $j$ the normal bundle is $j^*T_{Y/X}$. All blowups are absent on a neighborhood of its image by §2. The tangent sequence for the projection to the product of all elliptic coordinates over $X$ expresses this bundle as an extension of a trivial bundle by the sum of the row lines along $j$. Indeed each allowed row is open in its line bundle, whose relative tangent is the pullback of that line. The first $2q$ lines are trivial. Thus the total Chern class is that of $T_1$ or $T_1\oplus T_2$ restricted to the section. The canonical class of $X$ has bidegree $(2,2)$. Multiplying external classes uses $(a,b)\cdot(c,d)=ad+bc$. This gives precisely
$$
 a(Z)=8(n+1)
$$
in Theorem A and
$$
 a(Z)=8(n+m+3),\qquad b(Z)=16(n+1)
$$
in Theorem B. All values arise over $\mathbb Q$, proving the numerical assertions over every characteristic-zero field.

## 5. The actual deformation spaces

Work over $\mathbb C$. Let $r$ be the total number of rows, either $2q+1$ or $2q+2$. The section scheme of $\rho$ splits into open and closed pieces indexed by the integer slopes of every ordinary, correction and auxiliary elliptic coordinate. In fact the scheme of maps from $X$ to $E$ is a disjoint union of copies of $E$, one per slope. Each translation family is a closed immersion by evaluation at a fixed point and separatedness. It fills a neighborhood of each of its points since the tangent space of the map scheme is $H^0(X,\mathcal O_X)$, of dimension one. Thus the local ring is regular of dimension one and the closed translation family already has that dimension. The same holds for $E'$.

On a nonempty piece, after fixing the slopes, the ordinary and auxiliary translations vary in
$$
 E^N\times(E'\times E)^r.
$$
There are no restrictions on these translations. The correction coordinates are uniquely determined. Each of the first $2q$ rows adds a choice of trivialization, a $\mathbb G_m$-torsor. The positive rows then add vector bundles with fibres the global sections of the corresponding lines along the projected section.

Here are details ensuring that the description works on schemes. The universal section avoids the forbidden loci since it does so at every geometric point, so one may use the open descriptions in §2 even on nonreduced test schemes. A family of lines on $X$ determines a morphism to its Picard scheme by rigidifying at a chosen point. On the translation base the class formulas in §3 hold as morphisms, since they agree on geometric points of a reduced base. The class of the first correction line is zero once the correction slope vanishes. For the second, when $Q_j=0$, vanishing cuts out $w_j=\delta_j$ scheme-theoretically because $f^*$ is an injective homomorphism of abelian varieties in characteristic zero, hence a closed immersion. Once these conditions hold the rigidified families are trivial by the defining property of the Picard scheme. Before rigidification they are pulled back from lines on the translation base, yielding the indicated torsors of trivializations.

The positive lines come from families on $C$ of degrees $4(n+1)$ or $4(m+1)$, with the second also tensored by the fixed line on $D$. The degrees on $C$ exceed $2g(C)-2$, so their global sections form vector bundles by cohomology and base change. Tensoring with the fixed space of sections on $D$ in the second case gives the corresponding bundle on the product by the projection formula. Riemann–Roch gives ranks $4n+3$ and $3(4m+3)$, respectively.

Each piece is therefore smooth and irreducible, hence a connected component. Its dimension is
$$
 N+2r+2q+
 \begin{cases}
 4n+3 & \text{in Theorem A},\\
 4n+3+3(4m+3) & \text{in Theorem B}.
 \end{cases}
$$
This gives the constants $d_0$ in the statements.

Finally [Brion, *On automorphisms and endomorphisms of projective varieties*, Proposition 1](https://www-fourier.univ-grenoble-alpes.fr/~mbrion/autend_final.pdf#page=4) identifies the connected component of an idempotent $j\rho$ in the endomorphism scheme with the product of the section component of $j$ and the identity component of the automorphism scheme of $X$. The latter is trivial since $X$ has no vector fields. Thus the whole component consists of idempotents and has the computed dimension. The section scheme is open in the Hilbert scheme by the graph description of sections, so these dimensions also give the local dimensions there. Every described section component arises, and §4 rules out other retract surfaces of general type.

The undecidability is membership in explicitly determined sets of integers for one fixed smooth projective variety.

## 6. Independent prescription of both Chern numbers and dimension

**Theorem C.** For every computably enumerable relation $R\subseteq\mathbb Z^2\times\mathbb N$ a single smooth projective $Y/\mathbb Q$ and an integer $d_*$ can be chosen so that over $\mathbb C$
$$
 \{(a(Z),b(Z),\dim_{[Z]}\operatorname{Hilb}(Y))\}
 =
 \{(8n,4m,d_*+\ell):(n,m,\ell)\in R\}.
$$
The surfaces considered are again exactly the smooth general-type retract surfaces. The last coordinate is also the dimension of the connected component of the corresponding idempotent in the endomorphism scheme. Both schemes are smooth at the indicated points. Thus even with both intersection numbers fixed at zero, the possible component dimensions can be an arbitrary computably enumerable subset of $\mathbb N$ up to one additive shift.

To prove this, replace the input system by one with the following auxiliary integers. Write $\ell=4k+s$ with $k\ge0$ and $0\le s\le3$. Take three variables $\epsilon_j\in\{0,1\}$ with exactly $s$ zeros. Introduce two signed integer variables $p,q'$ satisfying
$$
 p+q'=n-k,\qquad 3p+2q'=-m-4(k+1).
$$
The coefficient matrix is unimodular, so these requirements lose no solutions. The resulting computably enumerable relation is implemented exactly as in §3, using differences of nonnegative variables for signed inputs. Write $p_z$ for the elliptic coordinate of any named integer variable $z$.

Keep the two ordinary rows per quadratic. Replace all positive rows by seven rows forbidding only the quotient onto $\mathcal O$. For a variable $z$ let
$$
 G_z=(p_z+p_0)^* L\otimes(p_z^*L)^{-1}\otimes(p_0^*L)^{-1}.
$$
It has degree $4z$ on $C$ at slope $z$. Fix a degree $-1$ line $J$ on $D$, using a rational point. The first four new lines and their bidegrees along a section are
$$
 \begin{array}{c|c}
 G_k\otimes(p_0^*L)^2 &(4(k+1),0)\\
 G_p\otimes J &(4p,-1)\\
 G_{q'}\otimes J^2 &(4q',-2)\\
 J &(0,-1).
 \end{array}
$$
Here pullback from $D$ is understood. The remaining three lines are $p_{\epsilon_j}^*\xi_P$ with the fixed infinite-order point $P=(1,1)$ of $E$. They have numerical class zero.

By §4 these lines give
$$
 a=8(k+p+q')=8n,\qquad
 b=-4\big(4(k+1)+3p+2q'\big)=4m.
$$
For deformations, the first row contributes $4k+3$ dimensions, and the next three contribute zero because their factors on $D$ have negative degree. Each of the last three contributes one exactly when $\epsilon_j=0$ and zero otherwise, by injectivity of $f^*$ on degree-zero classes. This is uniform in the translations since degree-zero classes are translation invariant. On each slope piece these dimensions are constant, so the vector bundle description of §5 still applies by cohomology and base change over the smooth translation base. Thus the seven rows together contribute $4k+3+s=\ell+3$ beyond the ordinary translations, torsors and all auxiliary translations. In the notation of §5 take $r=2q+7$ and $d_*=N+2r+2q+3$. Every allowed tuple is attained using zero choices in the seven line bundles. This proves Theorem C.

**Even the underlying complex normal bundle can be fixed.** Take $R=\{(0,0,\ell):\ell\in I\}$. Under the identifications with $X$ all the normal bundles have the same integral first Chern class, the external class of bidegree $(4,-4)$, since $k+p+q'=0$. Their second Chern class vanishes since $H^4(X,\mathbb Z)=\mathbb Z$ and $b=0$. On the real four-manifold $X$ a complex bundle of rank above two splits off trivial summands down to rank two by general position. At rank two the sole obstruction to a nowhere-zero section is its Euler class, the second Chern class, since the unit sphere is $S^3$. Splitting off that section leaves the determinant line, classified topologically by its first Chern class. Thus the surfaces are all algebraically isomorphic, their complex normal bundles are all topologically isomorphic, and the possible dimensions of their smooth local deformation spaces are exactly $d_*+I$.
