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
