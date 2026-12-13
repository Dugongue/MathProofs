# A polynomial-time family in projective 21-space with undecidable smooth rational curves

*Proposed proof pending independent review. The numerical bound uses [Sun, Theorem 1.1(ii), version 3](https://arxiv.org/pdf/2609.01594v3).*

## 1. The statement

There is a polynomial
$$
 F(u;X_0,\ldots,X_{21})\in\mathbf Z[u,X_0,\ldots,X_{21}]
$$
homogeneous of fixed degree greater than 22 in the projective variables with the following properties.

* For every nonnegative integer $u$ it defines a smooth hypersurface over $\mathbf Q$ containing the same cuspidal plane cubic.
* The set of $u$ for which this hypersurface has a smooth embedded rational curve over $\mathbf C$ is computably enumerable complete under polynomial-time many-one reductions in binary notation.
* On these inputs every smooth geometric rational curve is defined over $\mathbf Q$. The degree estimates in the supporting dimension argument hold on the chosen progression.

In general the ambient dimension is $2r+3$ for a representation of the set in Section 2 with $r$ integer unknowns. We combine the smaller dimension of the supporting projection argument with the polynomial-time conclusion. A single rational projection will work throughout an integer progression. No assertion of preserved sections at every complex parameter is needed.

## 2. Completeness on every progression

Choose a computably enumerable language $L$ of binary strings complete under polynomial-time many-one reductions, for example the universal acceptance problem with self-delimiting machine descriptions. For an integer $n$ with binary expansion beginning
$$
 1\,1^k\,0\,w
$$
where $|w|=k$, put $n$ in $B$ exactly when $w\in L$. Ignore all trailing bits and reject malformed inputs. The initial one is the leading bit. This is unambiguous and computably enumerable.

For any fixed $a\ge0,M\ge1$, the set of $u\ge0$ with $a+Mu\in B$ is still complete. Given $w$, append a fixed number of free bits to the indicated prefix, enough that the resulting interval has length at least $M$ and starts above $a$. Pick its first member congruent to $a$ modulo $M$ and output the quotient after subtracting $a$. This takes polynomial time with output bit length linear in the length of $w$. Thus the progression can be chosen after fixing a polynomial $G(n,z)$ representing $B$ over the integers.

## 3. Specialization on a progression

Let $Y\to U$ be an integral finite étale cover of a nonempty open in affine space over $\mathbf Q$ with coordinates $(n,c_1,\ldots,c_s)$. There are fixed rational $c^*$ and a progression of nonnegative integers $n=a+Mu$ such that all these specializations lie in $U$ and all the fibres are integral.

Shrink to an open carrying the connected Galois closure with group $\Gamma$. By Hilbert irreducibility choose a rational point $(n_0,c^*)$ there whose Galois fibre is a field. It is a Galois extension of $\mathbf Q$ with group $\Gamma$. Spread out the open and the finite étale $\Gamma$-torsor by inverting finitely many primes, also ensuring the point is integral in the model. By Chebotarev choose one distinct good prime for each conjugacy class of $\Gamma$ with that Frobenius class in this fibre.

Require $n$ to have the same reductions as $n_0$ at these primes and keep $c^*$ fixed. The Chinese remainder theorem gives an arithmetic progression. The specialized Galois image meets each specified conjugacy class since the reduced fibres agree as torsors and good reduction identifies Frobenius actions. A proper subgroup cannot meet every conjugacy class. Indeed in the transitive action on its cosets the average number of fixed points is one, while the identity fixes more than one, so some element has none. The image is therefore all of $\Gamma$, and acts transitively on the original fibre. Moving the initial term up the progression avoids any further finitely many excluded integers.

## 4. Application to the secant incidence

Use the construction in *Dimension and degree bounds for the smooth rational curve construction* below with $m=r+1$. Work over $\mathbf Q(n)$ and on a rational chart of the Grassmannian of centres for projection to $\mathbf P^{2m}$. The open conditions, dense smooth open of the main component and incidence of identified ordered pairs in Section 3 there are available over this field. In particular the smooth open is identified on an open with the fixed simultaneous-negation quotient. The integral incidence at the top of the tower records both a lift of the first endpoint and a third division of its first later elliptic coordinate.

If this incidence is nondominant, take an open with no identifications. Otherwise over $\mathbf Q(n)$ it is integral, dominant and generically finite by the projective bundle and Grassmannian argument there. Spread the tower out over $(n,c)$ where $c$ denotes the centre coordinates. After shrinking the base this gives finite étale covers, the top integral and of degree nine over the intermediate one. Here one uses the actual incidence on the chosen open, removing all exceptional pairs outside it by the dimension bounds in the supporting proof. The descriptions and elimination computations specialize after shrinking. The finite étale maps over the rational function field and their identifications with the incidences descend by finite presentation after inverting finitely many coefficients.

Apply Section 3 to the top cover, or to the identity cover in the nondominant case. This fixes one centre and a progression along which no endpoint of an identified pair belongs to a surviving section. Indeed integrality at the top forces integrality in both lower fibres by surjectivity. In the intermediate field the equality $Y_1=[3z_1]X$ on any such section would exhibit $[z_1]X$ as a rational point of the top degree-nine field extension. This is impossible. Thus projection preserves exactly the desired smooth curves along the progression. The open tangent and secant conditions also hold there.

With this fixed centre choose the containing smooth hypersurface over $\mathbf Q(n)$ by Section 4 of the supporting dimension argument, now in $\mathbf P^{2m+1}$. The conditions for smoothness and confinement hold after shrinking the parameter line. The tangent bound used to choose the hypersurface holds at the generic point by the projection conditions, independently of the arithmetic of the endpoints. The centre misses the plane of the extra cubic, so this cubic has fixed position. Clear denominators, move past the finitely many exceptional integer values in the progression and substitute $n=a+Mu$. Multiplying by a fixed integer gives integral coefficients. Evaluation of this fixed polynomial on binary inputs takes polynomial time. The section test gives exactly $a+Mu\in B$ for every nonnegative $u$, proving completeness by Section 2.

The proof is existential. There is no claim of small numerical coefficients or feasible sizes for the resulting equations.


---

# Dimension and degree bounds for the smooth rational curve construction

*Proposed companion to “Undecidability of the existence of a smooth rational curve on a smooth hypersurface”. The argument requires independent review. The numerical bounds below use a recent preprint.*

## 1. Statement

Suppose membership of $n$ in a computably enumerable complete subset of $\mathbf N$ is given by
$$
 \exists z\in\mathbf Z^r\quad G(n,z)=0,\qquad r\ge1
$$
for one fixed polynomial $G$. Put $m=r+1$.

1. One can take $N=2m+1=2r+3$ in the companion theorem, retaining the fixed singular cubic and the bijection with integral solutions. The smooth hypersurface then has dimension $2r+2$. This uses Hilbert irreducibility in choosing the linear projection for each input.
2. With $N=2m+2=2r+4$, the hypersurface equations can be taken from one algebraic family on an open subset of the parameter line, with at most finitely many inputs treated separately. This gives a polynomial-time transformation on binary integers.
3. Either construction gives constants $c,C>0$, independent of $n$ and $z$, with
$$
 c(1+\|z\|_2^2)\le \deg C_z\le C(1+\|z\|_2^2)
$$
for the smooth rational curve corresponding to each solution. All images and degrees are geometric.

Using Sun [1, Theorem 1.1(ii), version 3] gives $r=9$ and hence ambient projective dimensions **21** and **22** respectively. The bounds in terms of $r$ use no specific result on minimizing the number of unknowns.

## 2. Tangent spaces and projection

Use the notation of Sections 2–5 of the companion proof [2]. In particular $K'$ is the modified Kummer quotient, $Z_n\subset K'\times D$ the graph of the rational map to a cuspidal cubic, and $\theta$ the finite morphism destroying smoothness at the rejected points. Let $S=\theta(Z_n)$, and adjoin the disjoint fixed plane cuspidal cubic to form $S^+$. Enlarge the initial projective embedding linearly if needed. The main component has dimension $m$. Work geometrically throughout the dimension counts.

Make one modification to the section $s$ of the line bundle $M$ in [2]. In each factor use the product of the $a$ linear forms vanishing at the **distinct** points $\lambda([h]P)$ for $1\le h\le a$, in place of the $a$th power of one form. All these points have nontorsion lifts. The vertical-curve proof in [2] works verbatim with a finite union of slices $Y_i=\pm [h]P$. The assertions about torsion tuples and the classification of horizontal sections are unchanged.

Away from the four points $c_\eta$, the embedding dimension of $K'$ is at most $m+1$. This holds over the nonspecial base since the quotient there is smooth. At any other point than $c_\eta$ over a special value $\eta$, the coordinates have $W\ne0$ in the notation of [2]. On a chart $W_i\ne0$, the final block recovers $[v(z)]$ and hence $z\in K$. The ratio of $S W_i^2$ to $W_i^3$ recovers the affine coordinate $S/W_i$ of the intermediate graph, where $S$ in this ratio denotes the first homogeneous coordinate there. Conversely these data give the displayed coordinates of [2, (1)] by regular functions. This identifies the chart with a locally closed subscheme of $K\times\mathbf A^1$, since the remaining ratios $W_j/W_i$ equal $v_j(z)/v_i(z)$. Here $K$ is smooth at $z$ because some $Y_j=\pm [h]P$ with $1\le h\le a$ is nontorsion.

The points of the special fibres away from the $c_\eta$ at which $K'$ can be singular lie over intersections of at least two of the slices. Indeed on the chart just described the relation
$$
              h\,\delta(x)v_i=s,\qquad h=S/W_i
$$
holds in a local trivialization. At a point on just one slice $ds$ is nonzero in the corresponding elliptic coordinate, because $s$ has a simple zero in that factor and $\lambda$ is unramified there. On that coordinate the differential of $\delta(x)$ is zero. Thus the displayed relation gives a nonzero linear equation on the tangent space of the smooth $(m+1)$-dimensional chart ambient to the graph. This proves smoothness of $K'$ there. In the special fibre a pair of simultaneous slice conditions leaves at most $m-3$ dimensions on $K$, with at most one additional dimension from $h$, for a total of $m-2$. If $r=1$ there are no such intersections.

In choosing the functions $t,u_i,v$ for [2, (4)], include a closed point from each geometric component of the singular locus of $K'$ away from the $c_\eta$, together with all conjugates. Require $t=1$ there and regularity of all functions. This is compatible with the earlier Chinese remainder conditions since $q$ and $Q$ lie in a smooth fibre. The map to $D$ is then regular on an open dense in that singular locus for every $n$.

Except for the finite set of images of the $c_\eta$ and the points affected by $\theta$, consider the strata of $S^+$ on which the embedded projective tangent space has dimension $j$. Each such nonempty stratum has dimension $s_j$ satisfying
$$
             j+s_j\le 2m .
 \tag{1}
$$
Here are the details.

* Over the smooth locus of $K'$ the graph has $j\le m+2$ and is smooth where the rational map to $D$ is regular. The indeterminacy set on this smooth open has codimension at least two by properness of $D$ and the discrete valuation criterion at codimension one. Thus $j=m+2$ occurs only over a set of dimension at most $m-2$ with the $D$ coordinate equal to its cusp. The stratum $j=m+1$ has dimension at most $m-1$.
* Over singular points of $K'$ away from $c_\eta$, where the rational map is regular we have $j\le m+1$ on a set of dimension at most $m-2$. The remaining points of $K'$ in question form a set of dimension at most $m-3$. With smooth $D$ coordinate we therefore have $j\le m+2$ on a set of dimension at most $m-2$. With cuspidal $D$ coordinate we have $j\le m+3$ on a set of dimension at most $m-3$.
* The extra fixed plane cubic satisfies (1). At each omitted point, tangent-space dimension may initially be arbitrarily large.

For projection to $\mathbf P^{2m+1}$ choose a centre avoiding the closure of the union of ordinary secant lines through distinct points of $S^+$, of dimension at most $2m+1$, and the embedded tangent spaces away from the finite exceptional locus, by (1). These are nonempty open conditions. The resulting map to its reduced image is finite and injective on geometric points. It is an isomorphism off the exceptional images. Indeed the tangent map is injective there, so a geometric fibre at such a point is a single reduced point by Nakayama's lemma. Another application of Nakayama to the finite algebra yields the assertion. Every smooth embedded curve is preserved, including at the exceptional points, since its tangent line is a limit of ordinary secants. Conversely every smooth embedded curve in the image lifts by properness from the complement of the finite exceptional set and is a closed immersion upstairs. For this last assertion the lift is a section of the separated morphism restricted to the inverse image of the given curve. Consequently $j+s_j\le2m+1$ holds everywhere on the image, since each exceptional point now has tangent dimension at most $2m+1$.

## 3. Projection one dimension further

We describe a direct projection of the initial $S^+$ to $\mathbf P^{2m}$. For a general centre the projection is finite, since it is defined on the whole projective support and pulls the hyperplane bundle back to an ample bundle. Only finitely many ordered pairs of distinct points are identified. Indeed, for a fixed secant line the condition of meeting the centre has codimension $2m$ in the Grassmannian of centres. It follows also that pairs containing an endpoint in any given proper closed subset of the main component, or on the extra cubic, can be excluded altogether. For a tangent space of dimension $j\le 2m$ the meeting condition has codimension $2m+1-j$. By (1), no tangent injectivity is lost away from the finite exceptional set. These statements follow by the dimension of each incidence and the generic fibre dimension theorem.

The projection is therefore an isomorphism outside finitely many points of the image by the finite-algebra argument above. Every smooth rational curve downstairs lifts as a smooth embedded curve upstairs. For the converse we need to check the differential along the designated sections and to rule out unintended identifications of their points.

A surviving section only meets the special fibres at the distinguished points over $c_\eta$. Every section has the same tangent line there. In (1) of [2], $s$ is a unit along that germ and all nonconstant coordinates of the second projective factor vanish to order at least two. The first projection is the section parameter. The graph map is regular at the distinguished point, and $\theta$ is an isomorphism there, so the identical tangent vectors retain this property in the eventual embedding. Require the centre to miss the four lines obtained this way. It may also be required to miss the plane of the extra cubic. On the nonspecial part a surviving section avoids the finite pinched locus, and the tangent statement follows already from (1).

Choose a dense smooth open $V$ of the main component identified with an open of the simultaneous-negation quotient of $E^m$ over the nonspecial base. All endpoints of any identified pairs can be required to belong to $V$. Over $V$ take the connected degree-two étale cover that specifies a tuple $(X,Y_1,\ldots,Y_r)$ representing the point. Over this cover take the degree-nine étale cover specifying $R\in E$ with $[3]R=Y_1$. This composite cover is geometrically integral. In fact its total space is an open subset of $E^m$ with coordinate $R$ in place of $Y_1$.

Consider the incidence of a centre with an ordered pair of distinct points of $V$ identified in the projection. Also consider its pullbacks along the two successive covers of the first endpoint. All three incidences are geometrically integral. To see this, restrict to centres missing the support, and record the unique intersection point on the secant. Over the open set of distinct pairs the choices of a point on the secant form a projective line bundle. The centres containing that point form a relative Grassmannian, with the conditions of disjointness restricting to an open. The same construction applies after either pullback. If the first incidence fails to dominate the parameter space of centres, a general projection has no identifications. Otherwise the three maps to the Grassmannian are generically finite and dominant. Shrink to a common open on which they are finite étale.

By Hilbert irreducibility over $\mathbf Q$ applied on a rational chart of the Grassmannian, choose a rational centre satisfying the preceding open conditions for which the fibre of the top incidence is integral. This also makes the two lower fibres integral since the finite étale maps are surjective. The top fibre is then a field extension of degree nine over the intermediate fibre field. No endpoint of an identified ordered pair lies on a surviving section. Indeed, if it did, in the intermediate field we would have $Y_1=[3z_1]X$ by the section formula. The point $R=[z_1]X$ would give a rational point on that degree-nine field extension over the intermediate field, which is impossible. Here the equality can be tested at any embedding of the intermediate field into the algebraic closure, and changing the sign of the tuple preserves it.

Thus every surviving section maps injectively and immersively, hence as a closed immersion. The extra plane cubic is preserved as well. On the resulting reduced image all tangent strata satisfy $j+s_j\le2m$. Indeed (1) applies away from finitely many points, and at any additional exceptional point $j\le 2m$ by the ambient dimension.

## 4. Uniformity and effectivity

In the last argument the rational centre can be found by enumeration. Test avoidance of the indicated constructible sets and finiteness of the set of identified pairs by elimination. In the finite nonempty case, require integrality of the top fibre, tested by factoring over $\mathbf Q$ in the finite reduced algebra. One may impose étaleness over the parameter space as well by the standard Jacobian and finite algebra tests after shrinking. One can instead test directly that, for each number field factor of the intermediate fibre, the algebra of third divisions has no degree-one factor. Hilbert irreducibility ensures termination. The fixed extra cubic remains in a plane, and a projective coordinate change over $\mathbf Q$ restores its fixed position and parametrization.

In either case write $\mathbf P^k$ for the projection target. The bound $j+s_j\le k$ on its reduced image suffices to apply the relative confinement argument with $N=k+1$, after a linear inclusion. Indeed at a point of tangent dimension $j$, the forms of degree $\ell$ generating the ideal sheaf supply $N-j$ independent first derivatives. In the equation $\sum F_i L_i^D=0$, some $L_i$ is nonvanishing and the corresponding $F_i$ varies independently. The singular incidence above this stratum therefore has codimension at least $N-j-s_j\ge1$ in the coefficient space. Smoothness outside the support follows from Bertini. All remaining steps of [2, Section 6] are unchanged.

There is a uniform choice of $\ell$ even if the centre depends arithmetically on the input. Indeed, include the projection coefficients and coordinate changes as parameters alongside $n$. The equations for graph closure and elimination are obtained from one finite polynomial system in the variables and these parameters, using an extra scalar for affine cones and inverse variables for denominators. This follows by projecting the parametrization on the dense open where [2, (4)] is defined and applying the fixed-degree morphism $\theta$. Adjoin the disjoint plane cubic by ideal intersection. On each irreducible component of the parameter space compute the Gröbner bases over its function field. There is a nonempty open on which all the computations specialize, by retaining the nonvanishing of all divisors and leading coefficients used. Treat the closed complement by Noetherian induction. This gives a uniform bound on generator degrees, and multiplication by monomials raises them all to a common degree $\ell$. The choices of $D$ and the number of terms can then be made uniformly by the inequalities in [2]. The entire reduction is effective.

For $k=2m+1$ the centre choices used only open conditions. Make them and the choices of confinement forms over the rational function field in $n$, just as in [3, Section 1]. All conditions persist on a nonempty Zariski open by constructibility. Thus the output coefficients there can all be given by fixed rational functions in $n$. The finitely many exceptional integer inputs can be treated individually using the same $\ell$ and $D$. Evaluation and clearing denominators take polynomial time in the binary input length since all the rational functions are fixed. Taking $G$ for a polynomial-time complete halting set, with binary words coded by integers, gives completeness for the computably enumerable sets even under polynomial-time many-one reductions. One such set encodes a machine description followed by its input with an unambiguous prefix. For any fixed recognizer the required coding takes linear time.

## 5. Quadratic growth in the integral witnesses

For the embedding of $K'$ use the Segre bundle $\mathcal O(1,1)$ on the two factors in [2, (1)]. On the section of slopes $3z_i$ the original rational map there is everywhere defined. Pulling back along $E\to\mathbf P^1$ of degree two, the bundle $M$ has degree $2a(1+9\sum z_i^2)$, using the degrees of elliptic multiplication. The second block of projective coordinates in [2, (1)] consists of sections of $M^3$. Thus the section on $K'$ has degree exactly
$$
        h(z)=1+3a(1+9\textstyle\sum_i z_i^2).
$$
In the graph construction take the Segre embedding of $K'\times D$ with this bundle on $K'$ and the plane bundle on $D$. The three coordinates of the rational map to $D$ may be written as forms of a fixed common degree $L$ on $K'$, after clearing denominators on the affine chart used in [2, Section 4]. The homogeneous tuple can be chosen nonzero generically along every designated section. Indeed, that chart contains $q$, the local functions are polynomials in the affine coordinates there, and $t$ has order one on each such section. The extension to $D$ adds a degree between zero and $Lh(z)$, since cancelling common factors on the section only decreases degree. If $\theta$ uses forms of degree $b$, the final curve degree lies between $b h(z)$ and $b(1+L)h(z)$. The linear projections preserve it by the proved closed immersion property and the absence of base points. This proves the bounds in Section 1.

In particular, up to uniform quadratic rescaling of the radius, counting smooth rational curves of bounded degree on these hypersurfaces counts integral solutions in Euclidean balls. No multiplicity from the parametrization occurs since the curves are counted by their embedded images.

## Sources

1. Zhi-Wei Sun, [On Hilbert's tenth problem over the integers with few unknowns](https://arxiv.org/abs/2609.01594v3), Theorem 1.1(ii).
2. *Undecidability of the existence of a smooth rational curve on a smooth hypersurface*, companion research proof, Sections 2–6.
3. *A one-parameter family and a single-point test for smooth rational curves*, companion research proof, Section 1.
4. J.-P. Serre, *Topics in Galois Theory*, Chapter 3, for Hilbert irreducibility over number fields.



---

# A one-parameter family and a single-point test for smooth rational curves

*Companion to “Undecidability of the existence of a smooth rational curve on a smooth hypersurface”. Both arguments are proposed proofs pending independent review. Throughout, the question is the existence of a smooth embedded copy of the projective line.*

## 1. An algebraic family with a prescribed complex incidence locus

Let $W\subseteq\mathbf Z$ be any computably enumerable set. There exist a nonempty Zariski open $U\subseteq\mathbf A^1_{\mathbf Q}$ and a smooth projective family of smooth hypersurfaces
$$
 \mathcal H\subseteq\mathbf P^N\times U,\qquad \mathcal H\longrightarrow U
$$
of fixed degree greater than $N+1$ satisfying
$$
 \{\tau\in U(\mathbf C):\mathcal H_{\tau,\mathbf C}
       \text{ contains a smooth rational curve}\}
 = W\cap U(\mathbf C).
$$
In particular every complex parameter giving a yes-instance is an integer. The construction can include the same fixed singular rational cubic in every fibre.

Choose an integer polynomial $F(j,w)$ with $j\in W$ if and only if $F(j,w)=0$ for some integral tuple $w$, by the Davis–Putnam–Robinson–Matiyasevich theorem. The integer slopes in the companion argument are indexed here by $(j,w)$. We require one additional jet of the functions there.

On the elliptic curve take local formal primitives of the chosen invariant differential at $T$ and $O$, with constant terms zero. They exist over $\mathbf Q$ by termwise integration in formal parameters in characteristic zero. At the specified étale lift of $q$, require $t$ to agree through order two with the primitive on the first factor and $u_i$ with one third of the primitive on the corresponding later factor. The completed local rings at the rational étale lift and at $q$ are isomorphic. The same Chinese remainder construction therefore works using the cube of the maximal ideal at $q$, without changing the conditions elsewhere.

Along a section of slopes $3z_i$ through $q$, the pullbacks of the formal primitives agree exactly up to the multiplier $3z_i$, by the identity for invariant differentials and equality of their constant terms. Consequently $u_i/t=z_i+O(t^2)$, with $O(t^2)$ meaning divisibility by $t^2$ on the section. Choose $b\ge\max(1,\deg F)$. In the companion graph construction use
$$
 R_\tau=t^b\big(\tau-u_1/t+tF(u/t)\big),\qquad
 \kappa\big([t^{2b+3}:vR_\tau^2]\big).
$$
Here $R_\tau$ is a polynomial in the indicated local functions. On the section,
$$
 R_\tau=t^b\big(\tau-j+tF(j,w)+O(t^2)\big).
$$
Thus the second coordinate has order greater than $2b+3$ precisely when $\tau=j$ and $F(j,w)=0$. Otherwise its order is at most $2b+2$. Applying the same finite morphism with zero differential as in the companion proof gives exactly the claimed complex-parameter condition.

Here is why the hypersurfaces can be chosen algebraically in $\tau$. Perform all graph and image eliminations of the companion proof over $\mathbf Q(\tau)$. Remove the finite exceptional set for specialization of those computations. Choose homogeneous forms of one sufficiently high degree generating the ideal sheaf of the generic projective support, including the fixed extra cubic. Take a basis of the degree piece from the elimination ideal, multiplying lower-degree generators by monomials. The same list generates the specialized ideal sheaves after a further finite exclusion, by the elimination calculation and specialization of finite-dimensional row reduction. The corresponding normal-coordinate forms from enlarging the ambient space may be included from the outset. We only need generation of the ideal sheaf and the ambient normal derivatives.

Choose the linear forms and the tuple of coefficient forms in the relative confinement argument over the infinite field $\mathbf Q(\tau)$ itself. Independence of each indicated subset, the forest exclusions, and smoothness hold after specialization on a nonempty open. Indeed the bad incidences are algebraic with constructible projections missing the generic point, hence supported at finitely many parameters. Clear coefficient denominators and exclude their zeros. All these operations are effective by elimination. The resulting relative equation gives a smooth morphism on this open by the relative Jacobian criterion. The geometric containment proof applies fibre by fibre there. This proves the assertion.

For an infinite $W$ the smooth-curve locus on the complex parameter line is countably infinite and hence Zariski dense, with very general fibre admitting no smooth rational curve. For $W$ computably enumerable complete in the natural numbers, membership on the natural-number parameters of this single family remains computably enumerable complete. Removing a finite set does not alter many-one completeness of a nontrivial complete set, since finitely many exceptional answers can be hard-coded. The assertion here is existence of a reduction.

## 2. One point of one fixed hypersurface

There is also one smooth hypersurface $H/\mathbf Q$ with ample canonical bundle and a fixed cuspidal rational cubic $D_0\subset H$ on which the question whether a specified rational point lies on **any** smooth rational curve is computably enumerable complete.

More precisely, for any computably enumerable $W\subseteq\mathbf N$ construct $H,D_0$ with a parametrization $\kappa:\mathbf P^1\to D_0$ such that
$$
 \kappa([1:(n+1)^2])\text{ lies on a smooth rational curve of }H_{\mathbf C}
 \quad\Longleftrightarrow\quad n\in W .
$$
Every successful curve is defined over $\mathbf Q$. The varying point is smooth on $D_0$ and belongs to a singular rational curve regardless of the answer.

Choose an integral polynomial $F(j,w)$ expressing $j\in W+1$ on all integer inputs, including exclusion of nonpositive $j$. Put
$$
 G(j,w)=j^2\big(1-F(j,w)^2\big).
$$
Its positive values on integer tuples are exactly $(n+1)^2$ for $n\in W$. Indeed any nonzero integral value of $F$ makes the product nonpositive.

Use $K'$, $q$, $Q$, $c_\eta$, and the functions $t,u_i,v$ of Sections 2–4 of the companion proof. Index the coordinates $(u_i)$ by the tuple $(j,w)$. Use the cuspidal cubic $D$ with normalization
$$
 \kappa([a:b])=[a^3:a^2b:b^3].
$$
Its cusp is at $a=0$. This time take the graph closure $Z$ of
$$
 K'\dashrightarrow D,\qquad
 \kappa\big([t^b:v G^{\rm hom}(t,u)]\big)
$$
for any $b\ge\deg G$, where $G^{\rm hom}(t,u)=t^b G(u/t)$. It is regular near every $c_\eta$ and every point of $Q\setminus\{q\}$. On each section through $q$ the graph value there is $\kappa([1:G(j,w)])$, by division by $t^b$ along the section and the derivative calculation of the companion proof.

Use the reduced union $S=Z\cup(\{q\}\times D)$, embedded by a Segre product with the plane embedding on $D$ so that $D_0=\{q\}\times D$ is a plane cubic. Any smooth embedded rational curve in $S$ must be contained in $Z$, as $D_0$ is an integral singular curve. No smooth vertical rational curve occurs in $Z$ by Section 3 of the companion proof. A smooth curve through a marked point of $D_0$ is therefore a section through $q$, of precisely the integral form calculated there. Conversely those sections all exist and are smooth. The required equivalence follows by the positive-value property of $G$. An all-degrees confining smooth hypersurface containing $S$ transfers the assertion unchanged. The finite morphism with zero differential used in the companion proof is unnecessary for this anchored question.

## 3. A direct field-theoretic consequence

In Section 2 take $W=\mathbf N$. On the real field name the real points of the union of all smooth geometric rational curves in $H$ by a single predicate in projective coordinates. Then the positive real parameters $y$ for which $\kappa([1:y])$ satisfies the predicate are exactly the positive integer squares. Thus the predicate existentially defines $\mathbf N$ by testing $y=(x+1)^2$ for $x\ge0$.

The first-order theory has the Turing degree of truth in standard second-order arithmetic. For the lower bound, arithmetic on the defined naturals codes subsets by real numbers with ternary digits zero or two in odd positions and zero in even positions, starting with position one after the radix point. The code of $A$ is $\sum_{n\in A} 2\cdot 3^{-2n-1}$. The inserted zeros avoid ambiguous tails, and digit tests use only arithmetic powers, integer parts and inequalities. For the upper bound enumerate the possible degrees of the smooth curve. In each degree quantifier elimination over the algebraic closure decides the existence of a tuple of binary forms giving a closed immersion with a prescribed point of its image, as a constructible condition on that point. The countable union gives an arithmetic test on real Cauchy codes. Real quantifiers then translate to set quantifiers in second-order arithmetic.

## Sources

1. Yu. V. Matiyasevich, [Diophantine representation of enumerable predicates](https://doi.org/10.1070/IM1971v005n01ABEH001004).
2. Companion proof, *Undecidability of the existence of a smooth rational curve on a smooth hypersurface*, especially Sections 2–6.
3. [Undecidable connectivity by rational curves on a fixed smooth projective variety](https://hexagonmath.org/2612.00539v1), for the related arithmetic interpretation using a chain class.


---

# Undecidability of the existence of a smooth rational curve on a smooth hypersurface

*Proposed research proof. This argument needs independent verification and a fuller priority check. It does not use a Diophantine definition of the integers in the rationals.*

## 1. The decision problem

**Theorem.** There exist fixed integers $N\ge5$ and $d>N+1$ such that the following problem is computably enumerable complete. The input is the equation over $\mathbf Q$ of a smooth degree-$d$ hypersurface $H\subset\mathbf P^N$. Does $H_{\mathbf C}$ contain a **smooth embedded rational curve**?

The reduction has the following additional features.

* Each input hypersurface produced contains the same singular rational plane cubic.
* Every smooth geometric rational curve on a produced hypersurface is defined over $\mathbf Q$ and isomorphic there to $\mathbf P^1$. The answer on the produced inputs is unchanged over any extension of $\mathbf Q$.
* The smooth geometric rational curves on the produced hypersurface are in bijection with the integral tuples solving a fixed polynomial equation with a single numerical input.

No bound is imposed on the degree of the curve. The distinction between smooth and singular images is necessary for this construction. It does **not** prove undecidability of the existence of an arbitrary nonconstant morphism from the projective line. In fact the same cuspidal cubic supplies such a morphism on every produced input.

The argument has four steps. A modified Kummer quotient forces every smooth horizontal rational curve to be a section indexed by integers and two-torsion points. Its vertical rational curves are made cuspidal. A graph of a rational function evaluates an arbitrary polynomial in the integer slopes at one point of a section. A finite morphism with zero differential at selected points destroys smoothness precisely for the unwanted sections. Finally a relative containment estimate puts the projective scheme in a smooth hypersurface without introducing rational curves of any degree.

## 2. The elliptic curve and four special fibres

Work over $\mathbf Q$, taking geometric points over algebraically closed extensions. Fix
$$
 E\ \colon\quad y^2+xy+5y=x^3,\qquad T=(0,0),\qquad P=(2,1).
$$
Write $O$ for the origin. The discriminant is $5^3(1-27\cdot 5)$ and $c_4=-119$. The nonintegral $j$-invariant excludes complex multiplication, so $\operatorname{End}(E)=\mathbf Z$ geometrically. The tangent $y=0$ at $T$ has triple contact, so $T$ has order three. The slope at $P$ is $11/9$, giving $x(2P)=-104/81$. The integral short model
$$
 U=36x+3,\qquad V=108(2y+x+5),\qquad V^2=U^3+3213U+281934
$$
has nonintegral $U(2P)$, so $P$ has infinite order by Nagell–Lutz.

Let $\lambda:E\to\mathbf P^1=E/\{\pm1\}$ be the quotient, with four branch values $\Delta=\lambda(E[2])$. Choose $r\ge1$. For the simultaneous negation quotient
$$
 K=E^{r+1}/\{\pm1\},\qquad (X,Y_1,\ldots,Y_r)\in E^{r+1},
$$
the individual quotients define a finite map $\nu:K\to(\mathbf P^1)^{r+1}$. The quotient map $E^{r+1}\to K$ is étale off the images of the two-torsion tuples. Let $x:K\to\mathbf P^1$ denote the first projection.

Choose a sufficiently large $a$ and put $M=\nu^*\mathcal O(a,\ldots,a)$. Since $\nu$ is finite, $M$ is ample and $M\otimes x^*\mathcal O(-4)$ is very ample for large $a$. Let $v=(v_i)$ be embedding sections of this last bundle, let $\delta$ be a binary quartic vanishing precisely on $\Delta$, and set $w_i=\delta(x)v_i$. Take $s$ to be the pullback of the product of the $a$th powers of linear forms vanishing at $\lambda(P)$ in the individual factors. In particular $s$ is nonzero at the image of every tuple of torsion points.

Use the rational map
$$
 \Psi:K\dashrightarrow\mathbf P^1\times\mathbf P^b,\qquad
 z\longmapsto
 \big(x(z),[s^3:s\,w^{\otimes2}:w^{\otimes3}]\big).
 \tag{1}
$$
Tensor powers here just list all products of the indicated number of coordinates. Let $K'$ be the reduced closure of its image, and $x'$ its first projection. Over $\mathbf P^1\setminus\Delta$ the last block recovers the embedding $[v]$ via a Veronese embedding. The map is proper over that base open and an isomorphism onto the corresponding open of $K'$. At any point over $\eta\in\Delta$ with $s\ne0$, (1) is defined and gives the single point $c_\eta=(\eta,[1:0:0])$.

**Vertical curves.** Every integral rational curve in a fibre of $x'$ is singular at some $c_\eta$. Away from $\Delta$ the fibres are copies of $E^r$ and contain no rational curves. Over $\eta\in\Delta$ consider the graph closure of $[s:w]$ over $K$ first. The map
$$
 [S:W]\longmapsto[S^3:S\,W^{\otimes2}:W^{\otimes3}]
$$
is everywhere defined on that projective space, so by properness the intermediate graph covers $K'$ after retaining $x$. A point of the special fibre other than $c_\eta$ must have $W\ne0$ and lie above some $z$ with $x(z)=\eta$ and $s(z)=0$. Moreover $[W]=[v(z)]$, by the closed proportionality equations on the intermediate graph. The final block therefore recovers $z$ away from $c_\eta$.

On this locus at least one $Y_i$ equals $P$ or $-P$ upstairs. For a fixed $i$ this subset of the reduced special fibre of $K$ is a copy of $E^{r-1}$. Indeed $X$ is a specified point of order dividing two, and simultaneous negation interchanges the two disjoint slices $Y_i=P$ and $Y_i=-P$. The quotient restricts to an isomorphism from either slice. Thus an integral rational curve off $c_\eta$ projects constantly to this finite union, since its map from the normalization extends to the whole projective line and a map to an abelian variety is constant. For fixed $z$ its image lies in
$$
 [S^3:S R^2 v(z)^{\otimes2}:R^3 v(z)^{\otimes3}],
 \qquad [S:R]\in\mathbf P^1.
$$
This is a plane cuspidal cubic with cusp $c_\eta$. Any closed integral curve contained in it must be that cubic. This proves the assertion, including any curves introduced by taking the closure in (1).

## 3. Smooth horizontal curves are sections

We will take the graph closure $Z$ of a rational map from $K'$ to a fixed cuspidal cubic $D$, regular near every $c_\eta$. For the moment consider any such graph.

First, $Z$ has no smooth vertical rational curves. A vertical rational curve projecting to a point of $K'$ would be a curve in a copy of $D$, hence singular. If its projection is a curve, the projection is a cuspidal cubic singular at $c_\eta$ by Section 2. Since the graph projection is an isomorphism near $c_\eta$, that cusp remains singular upstairs.

Now let $C\simeq\mathbf P^1$ be a smooth embedded horizontal curve in $Z$, with composite $p:C\to\mathbf P^1$ nonconstant. Invert (1) on the nonspecial fibres. Properness extends the resulting map to $\gamma:C\to K$ with $x\gamma=p$. Wherever $\Psi$ is defined on $\gamma$, its composite agrees with the original projection of $C$ to $K'$ by separatedness.

Normalize $C$ in the quadratic algebra obtained by pulling back the generic double cover $E^{r+1}\to K$ along $\gamma$. It cannot split, since a splitting would give a nonconstant rational lift from $\mathbf P^1$ to an abelian variety. We obtain a connected smooth double cover $\rho:C'\to C$ and a morphism $f:C'\to E^{r+1}$. Branch points can occur only where $\gamma$ maps to an image of a two-torsion tuple. There $s\ne0$, so the point projects to some $c_\eta$ in $K'$. Each of these points has just one lift to $Z$. Because $C$ is **embedded**, there are at most four branch points. Riemann–Hurwitz gives $g(C')\le1$, and nonconstancy of $f$ excludes genus zero. Thus $g(C')=1$ with exactly four branch points.

Choose a ramification point as origin on $C'$. Its image is a two-torsion tuple. By rigidity, $f$ is a homomorphism translated by this tuple, and its first coordinate $f_X$ is a translated isogeny. Whenever $p$ has value in $\Delta$, the first coordinate of every point above it is two-torsion. The inverse image of torsion under an isogeny is torsion, so all the coordinates of $f$ there are torsion. This proves that $s\ne0$ at **every** point of $\gamma(C)$ over $\Delta$. In particular the possible indeterminacy of (1) introduces no further cases.

Each of the four special fibres on $C$ consists of a single point, by uniqueness of the lift of $c_\eta$ and injectivity of the embedding. If $h=\deg p$, those fibres contribute $4(h-1)$ to ramification, at most $2h-2$. Thus $h=1$.

The identity $\lambda f_X=p\rho$ now gives $\deg f_X=1$. Identifying $C'$ with $E$ by this coordinate shows that the lift has the form
$$
 Y_i=[a_i]X+T_i,\qquad a_i\in\mathbf Z,\quad T_i\in E[2].
 \tag{2}
$$
Indeed morphisms of elliptic curves are translates of homomorphisms, and the deck transformation acts by simultaneous negation. Conversely every tuple (2) descends to a section of $K'\to\mathbf P^1$, since (1) is defined over all points of the tuple above the special fibres. Whenever the rational map defining $Z$ is defined generically on that section, it lifts uniquely to a section of $Z$ by properness. A section of a separated morphism is a closed immersion.

## 4. A graph that evaluates a polynomial on the slopes

By the Davis–Putnam–Robinson–Matiyasevich theorem [1], choose one integer polynomial $G(n,z_1,\ldots,z_r)$ with computably enumerable complete solubility in the integers $z_i$ as $n$ varies over the natural numbers. Natural-number witnesses can be replaced by sums of four squares. Fix $b_0\ge1$ bounding the total degree in the $z_i$.

The nonspecial fibre at $\lambda(T)$ is a copy of $E^r$ by using $X=T$ as the representative. Every section (2) meets it at a point of the finite set $Q$ corresponding to $E[6]^r$. Let $q$ be the point corresponding to all $Y_i=O$. It is rational over $\mathbf Q$, and the section passes through it precisely when
$$
 T_i=O,\qquad a_i=3z_i\quad\text{for integers }z_i
 \tag{3}
$$
for every $i$, since $T$ has order three.

Fix an invariant nonzero differential $\omega$ on $E$ over $\mathbf Q$. Using the étale lift $(T,O,\ldots,O)$ to specify cotangent vectors at $q$, choose functions $t,u_1,\ldots,u_r,v$ regular on an affine open containing $Q$ and all $c_\eta$ such that
$$
 t(q)=u_i(q)=0,\quad dt(q)=\omega_X,\quad
 du_i(q)=\tfrac13\omega_{Y_i},\quad v(q)=1,
$$
and $t=1,\ v=0$ at every point of $Q\setminus\{q\}$ and every $c_\eta$. These conditions are over $\mathbf Q$. Use an affine chart avoiding none of the specified points and apply the Chinese remainder theorem to the first infinitesimal neighbourhood of $q$ and the other reduced finite loci. Along each section (3), $t$ has order one at $q$ and $u_i/t$ has value $z_i$ there. This follows from pullback of invariant differentials by multiplication on $E$.

Use the cuspidal cubic $D$ with normalization
$$
 \kappa([a:b])=[a^3:ab^2:b^3].
$$
Write $d_0=\kappa([1:0])$ and $d_\infty=\kappa([0:1])$. For the numerical input $n$, let $Z_n$ be the reduced graph closure of
$$
 K'\dashrightarrow D,\qquad
 \kappa\!\left([t^{2b_0+1}:v\,G_n^{\rm hom}(t,u)^2]\right),\qquad
 G_n^{\rm hom}(t,u)=t^{b_0}G(n,u_1/t,\ldots,u_r/t).
 \tag{4}
$$
This is regular near all four $c_\eta$ and all points of $Q\setminus\{q\}$, where its value is $d_0$. Section 3 applies. Every section (2) meets the domain generically. For one through $q$, the value in its graph extension is exactly
$$
 \begin{cases}
 d_0 & G(n,z)=0,\\
 d_\infty & G(n,z)\ne0 .
 \end{cases}
$$
Indeed, in the second case the second homogeneous coordinate before $\kappa$ has order $2b_0$ and the first has order $2b_0+1$. In the first case the second has order at least $2b_0+2$, allowing infinite order. This strict separation is the reason for the square and the odd exponent.

## 5. Destroying smoothness at a finite set

Embed $K'\times D$ in a fixed projective space $\mathbf P^M$. Let
$$
 B=\big((Q\setminus\{q\})\times\{d_0\}\big)
 \ \cup\ \{(q,d_\infty)\}
$$
as a finite reduced subset defined over $\mathbf Q$, whether or not all these points are on every graph.

There is a finite morphism $\theta:\mathbf P^M\to\mathbf P^J$ to its image, injective on geometric points and an isomorphism onto its image away from $B$, whose differential vanishes at every point of $B$. To construct it, choose a linear form $l$ nonzero on $B$ and a large integer $b$. Use the system of degree-$b$ forms $h$ satisfying $d(h/l^b)=0$ at every point of $B$. Values at the finite set are arbitrary by first-order interpolation for large $b$. Off $B$ this system contains the products of all linear forms with degree-$(b-1)$ forms vanishing to order two on $B$. The latter forms have no base points off $B$ for large $b$, so these blocks recover the original projective coordinates locally, separating all points off $B$ from one another and from $B$. This proves the claimed properties. Properness and finite fibres give finiteness. The condition on derivatives holds in the target chart supplied by $l^b$.

Let $S_n=\theta(Z_n)$ with reduced structure. Every smooth embedded rational curve in $S_n$ lifts to $Z_n$ via the inverse off the finite set, extended by properness from the smooth source. If it passed through $\theta(B)$, the differential of its inclusion into projective space would be zero there by the chain rule, impossible for a closed immersion. Hence it avoids $\theta(B)$ and lifts isomorphically. Conversely a smooth curve in $Z_n$ avoiding $B$ stays smooth and embedded.

By Sections 3 and 4, the surviving smooth rational curves are exactly the sections (3) satisfying $G(n,z)=0$. All other sections are removed from the smooth-curve problem by their one contact with $B$. There are no vertical smooth rational curves. Distinct tuples give distinct curves because over a general $X$ the simultaneous quotient has a unique representative with that specified first coordinate. All surviving curves are defined over $\mathbf Q$ and isomorphic to $\mathbf P^1$ by the section construction.

## 6. A uniform smooth hypersurface

Embed the $S_n$ in their common projective space and adjoin a fixed cuspidal plane cubic in a disjoint linear block, obtaining $S_n^+\subset\mathbf P^q$. This adds no smooth rational curve, since an integral curve in the union lies in one member. All dimensions and ambient spaces used so far are independent of the numerical input $n$.

The equations of $S_n^+$ are effectively obtainable with a uniform degree bound for generators of the ideal sheaf. Here are details about uniformity. All auxiliary data before (4) and in the pinching morphism are fixed rational algebraic data. Graph closure in (4) can be computed by eliminating on a dense affine open where $t\ne0$ and the functions are defined. This open is independent of $n$. The output is the scheme-theoretic closure of the graph on that reduced integral open, hence reduced and integral. One can directly eliminate for the image under $\theta$ on the same open. Use the affine cone with an extra scalar for homogeneous coordinates, and inverse variables for nonvanishing denominators. Taking closure gives the projective image because $\theta$ is proper. A fixed union is given by ideal intersection, also by elimination.

For uniformity, perform the finite Gröbner basis computations over $\mathbf Q(n)$ with an elimination order, recording every nonzero coefficient used as a divisor or leading coefficient during the algorithm. Outside the zeros and poles of finitely many nonzero univariate polynomials the same computations specialize, giving the elimination ideals of the specialized data. There are only finitely many exceptional integer inputs, which can be processed separately. Thus one common degree $\ell$ suffices to generate the twisted ideal sheaf of every $S_n^+$ by degree-$\ell$ forms, by multiplying lower-degree generators by monomials.

For clarity we give the geometric confinement argument from [2] with uniform constants. Linearly include $\mathbf P^q$ in $\mathbf P^N$ for $N>2q$ and $N\ge5$, and include the normal coordinates among ideal generators, multiplying to degree $\ell$ as needed. Put
$$
 R=\dim H^0(\mathbf P^N,\mathcal O(\ell)),\qquad
 m\ge R+5N+2,\qquad
 D>N\big[m^2(\ell+1)+\ell\big],\qquad d=D+\ell>N+1.
$$
Use the equation
$$
 \sum_{i=1}^m F_i L_i^D=0
 \tag{5}
$$
with $F_i\in V_n=H^0(\mathbf P^N,\mathcal I_{S_n^+}(\ell))$. Choose the $L_i$ so every $N+1$ are independent and no projective line has nonzero restrictions of the used forms proportional across all edges of any forest of $2N-1$ edges on the indices. For a fixed line, restrictions vary independently among binary linear forms. Rooting each tree, each nonroot costs one condition. Lines vary in dimension $2N-2$, so the finitely many exclusions leave a nonempty open set. Next choose the $F_i$ so every $\dim V_n$ of them span and (5) is smooth. Off $S_n^+$ the linear system is basepoint free, so Bertini applies. On it, varying an $F_i$ with nonvanishing $L_i$ supplies at least $N-q>\dim S_n^+$ independent normal derivatives. The singular incidence is therefore proper. These open choices admit rational points, found effectively by enumeration with algebraic tests for the displayed properties.

Suppose $\gamma:\mathbf P^1\to H$ has degree $e>0$ and image outside the prescribed locus. Set $f_i=F_i(\gamma)$ and $l_i=L_i(\gamma)$. More than $4N$ terms $f_i l_i^D$ are nonzero by the spanning conditions. Join surviving indices in a graph when their terms occur together in a minimal constant linear dependence. No vertex is isolated, by (5). A spanning forest therefore contains at least $2N-1$ edges. Keep that many.

For each edge choose a minimal dependence of size $s$. Subtract the common zero divisor of its terms. The resulting $s$ sections of degree $b$ have no common zero. If $n_i$ counts their distinct zeros, the Wronskian bound on the projective line gives
$$
 b\le(s-2)\sum n_i-(s-1)(s-2).
$$
Indeed any $s-1$ terms form a basis. Their Wronskian is nonzero in characteristic zero, as seen by putting the germs in distinct leading orders and using the Vandermonde determinant. Its degree is $(s-1)b-(s-1)(s-2)$ by the chain rule. Locally omit a nonvanishing term. Each remaining term of order $v$ contributes at least $\max(0,v-s+2)$ to its vanishing order. The Wronskian changes only by a constant under basis change, so summing gives the inequality. The proportional case $s=2$ gives $b=0$.

As $n_i\le(\ell+1)e$, comparing the ratios of two terms on the edge gives
$$
 D\deg(l_i/l_j)\le b+\ell e\le \big[m^2(\ell+1)+\ell\big]e.
$$
Write each ratio as $u/v$ in coprime homogeneous forms of its degree. The rows $vL_i-uL_j$ annihilate the generic point of the map and have rank $N$ over the function field. Otherwise their projective kernel contains a line through that point, giving the forbidden proportionalities with nonzero restrictions. Choose $N$ independent rows. Their signed maximal minors recover $\gamma$ generically, so $e$ is at most the sum of the corresponding ratio degrees. This contradicts the choice of $D$. Therefore every geometric rational curve is contained in $S_n^+$.

Consequently all smooth rational curves on the computed hypersurface are precisely the surviving sections of Section 5. Including the fixed cubic ensures geometric rational curves exist even on negative instances. The construction is uniform in the numerical input with fixed $N,d$, and adjunction gives ampleness of the canonical bundle.

## 7. Complexity and scope

For the upper bound enumerate curve degrees. In each degree, tuples of homogeneous binary forms without common zero, satisfying (5) or the given input equation, parametrize maps. Injectivity on geometric points and nonzero differential everywhere are expressible over algebraically closed fields by quantifier elimination. For a proper map of a smooth curve these conditions give a closed immersion. Thus existence of a smooth embedded rational curve is computably enumerable. The reduction proves completeness. It also rules out a recursive upper bound for the least degree of a successful smooth rational curve in terms of the input equation length on this fixed-dimensional, fixed-degree family.

The following distinction is central. The pinching in Section 5 can turn smooth rational curves into singular ones, so it need not destroy their parametrizations. The theorem concerns closed **smooth** rational curves. It does not address absence of all rational images or Brody hyperbolicity.

## References

1. Yu. V. Matiyasevich, [Diophantine representation of enumerable predicates](https://doi.org/10.1070/IM1971v005n01ABEH001004), *Math. USSR-Izv.* 5 (1971), 1–28.
2. *Rational curves of every degree on a single smooth hypersurface*, research manuscript, §1. Section 6 uses its relative Wronskian and forest construction.
3. [Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface](https://hexagonmath.org/2612.00619v1), for related bounded-degree preservation and rational-line incidence.
4. J. H. Silverman, *The Arithmetic of Elliptic Curves*, for the classical facts on morphisms, torsion and complex multiplication used in Sections 2–3.
