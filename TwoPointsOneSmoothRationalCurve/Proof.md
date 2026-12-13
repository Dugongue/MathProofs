# One smooth rational curve through two rational points is undecidable, even when two lines always suffice

*Proposed proof in characteristic zero. Independent review and a priority search remain necessary. The only arithmetic undecidability input is the classical theorem over the integers.*

## 1. Main theorem

There are a fixed smooth projective hypersurface $H/\mathbf Q$ of ample canonical bundle, a rational point $o$ and a projective line $L\subset H$ over $\mathbf Q$ with $o\notin L$, such that the following decision problem is computably enumerable complete. Given $n\in\mathbf N$, decide whether $o$ and the point $p_n=[1:n]$ of $L$ lie together on **one smooth rational curve** in $H_{\mathbf C}$.

Every pair in the question already lies on a chain of two rational lines over $\mathbf Q$, through the same intermediate point. Every successful smooth geometric curve is defined and isomorphic to $\mathbf P^1$ over $\mathbf Q$. The decision set is unchanged under any extension of $\mathbf Q$.

More generally, let $W\subseteq\mathbf Z^k$ be any computably enumerable set, $k\ge1$. One can choose a linearly embedded $L=\mathbf P^k_{\mathbf Q}$ and an anchor as above such that for **every** $z\in\mathbf C^k$ one has
$$
 \text{A smooth rational curve in }H\text{ contains }o\text{ and }[1:z]
 \quad\Longleftrightarrow\quad z\in W.
 \tag{1}
$$
For $k>1$ the two lines joining the points still have a fixed intermediate point. The second line may vary in $L$.

The proof records an integer tuple as the tangent direction of a section of a modified Kummer quotient. A graph closure turns a polynomial in this tangent direction into the position of a point on the curve. Smooth embeddedness is essential. The theorem makes no claim that the existence of a possibly singular irreducible rational image through two points has the same decision set.

## 2. The elliptic curve

Take
$$
 E\ \colon\quad y^2+xy+5y=x^3,\qquad T=(0,0),\qquad P=(2,1).
$$
Write $O$ for the origin. The discriminant is $5^3(1-27\cdot5)$ and $c_4=1-24\cdot5=-119$. The nonintegral $j=c_4^3/\Delta_E$ excludes complex multiplication, so $\operatorname{End}(E)=\mathbf Z$ geometrically. The tangent line $y=0$ at $T$ meets $E$ with multiplicity three there, making $T$ of exact order three. The tangent slope at $P$ is $11/9$, and $x(2P)=-104/81$. In the integral short model
$$
 U=36x+3,\qquad V=108(2y+x+5),\qquad V^2=U^3+3213U+281934
$$
the coordinate $U(2P)$ is nonintegral. Thus $P$ has infinite order by Nagell–Lutz. Only these three elementary properties of the chosen curve will be used.

Write $\lambda:E\to E/\{\pm1\}=\mathbf P^1$ for the quotient and $\Delta=\lambda(E[2])$ for the four branch values. In particular $\lambda(T)\notin\Delta$.

## 3. Contracting four special fibres while retaining torsion points

Choose an integer $r\ge k$ to be specified below. Write
$$
 A=E^{r+1},\qquad K=A/\{\pm1\},
$$
where negation acts simultaneously on the coordinates $(X,Y_1,\ldots,Y_r)$. The finite quotient is a normal projective variety. The map $A\to K$ is étale off the images of the two-torsion points. The coordinate quotients induce a finite map $\nu:K\to(\mathbf P^1)^{r+1}$. Denote its first projection by $x$.

Put $F=x^{-1}(\Delta)$ with reduced structure. Take a sufficiently high power $M$ of the ample line bundle $\nu^*\mathcal O(1,\ldots,1)$. It has a section $s$ formed by taking the corresponding power of the product of linear forms vanishing at $\lambda(P)$ on each factor. Thus $s$ is nonzero at the image of every tuple of torsion points. Take a basis $w_1,\ldots,w_b$ of $H^0(K,\mathcal I_F\otimes M)$ and form
$$
 \Psi:K\dashrightarrow\mathbf P^1\times\mathbf P^b,\qquad
 z\longmapsto\big(x(z),[s(z):w_1(z):\cdots:w_b(z)]\big).
$$
Let $K'$ be the reduced closure of the image and $x'$ its first projection. Over $\mathbf P^1\setminus\Delta$ this map is an isomorphism onto the corresponding open of $K'$. Indeed, a lower power of the ample bundle generates the twisted ideal, and multiplying its generators by a very ample complementary system recovers an embedding wherever one generator is nonzero. The map there is proper relative to the base open, since $K$ is projective. On the special fibres every point where $s\ne0$ maps to the single point
$$
 c_\delta=(\delta,[1:0:\cdots:0]),\qquad\delta\in\Delta.
$$
The rational map may be indeterminate elsewhere on those fibres. The proof below explains why those loci cannot create additional smooth horizontal curves.

## 4. A section criterion stable under taking graphs

Let $Z$ be the reduced graph closure of any rational map from $K'$ to a projective variety, regular on a neighbourhood of the four points $c_\delta$. The projection $Z\to K'$ is an isomorphism over that neighbourhood. Let $C\simeq\mathbf P^1$ be a smooth embedded curve in $Z$ on which the composite $p:C\to K'\to\mathbf P^1$ is nonconstant. Then $p$ has degree one.

To see this, invert $\Psi$ off the special fibres. Properness extends the resulting map from the smooth curve to a morphism $\gamma:C\to K$, with $x\gamma=p$. Where $\Psi$ is defined on $\gamma$, its composite agrees with the original projection of $C$ to $K'$ by separatedness. Pull back the generic double cover $A\to K$ along $\gamma$ and normalize $C$ in the resulting quadratic algebra. This algebra cannot split. A splitting would give a nonconstant rational lift $C\dashrightarrow A$, which extends by properness and is impossible because an abelian variety contains no rational curves.

We obtain a connected smooth double cover $\rho:D\to C$ and a morphism $f:D\to A$. A branch point on $C$ can only map under $\gamma$ to an image of $A[2]$. At such a point $s$ is nonzero, so its projection in $K'$ is $c_\delta$ for some $\delta\in\Delta$. Each $c_\delta$ has only one lift to $Z$. As the original $C$ is embedded in $Z$, there are at most four branch points. Riemann–Hurwitz gives $g(D)\le1$, and nonconstancy of $f$ rules out genus zero. Thus $D$ has genus one and the cover has exactly four branch points.

Choose a ramification point as origin of $D$. Its image in $A$ is two-torsion. By rigidity, $f$ is a homomorphism translated by that point, and its first coordinate $f_X$ is a translated isogeny. Whenever $p$ has a value in $\Delta$, the first coordinate of any point of $D$ above it is two-torsion. Inverse images of torsion under an isogeny are torsion. Hence all the coordinates of $f$ there are torsion. It follows that $s$ is nonzero at **every** point of $\gamma(C)$ over $\Delta$, including any which did not initially give ramification. In particular there is no indeterminacy of $\Psi$ along this curve.

Each of the four fibres of $p$ at $\Delta$ therefore consists of just one point, by the uniqueness of the lift of $c_\delta$ to $Z$ and injectivity of the original embedding. If $h=\deg p$, those four fibres account for $4(h-1)$ units of ramification, at most $2h-2$. Thus $h=1$.

The identity $\lambda f_X=p\rho$ now shows that $f_X:D\to E$ has degree one. In this coordinate, the remaining components have the form
$$
 Y_i=[a_i]X+T_i,\qquad a_i\in\mathbf Z,\quad T_i\in E[2].
 \tag{2}
$$
Indeed any morphism of elliptic curves is a translate of a homomorphism, and the deck transformation acts by simultaneous negation on the lift. This last condition forces $T_i=-T_i$.

Conversely every graph (2) descends to a section of $K'\to\mathbf P^1$. The quotient by negation gives the section first on $K$, and all coordinates over the four branch values are torsion, so $\Psi$ is defined along it. When the rational map defining $Z$ is defined generically on this section, the section lifts uniquely to $Z$ by properness. A section of a separated morphism is a closed immersion. Thus all these lifts are smooth embedded copies of the projective line, regardless of their projective degrees.

## 5. Reading an arbitrary polynomial in the slopes

By the Davis–Putnam–Robinson–Matiyasevich theorem [1], with the usual integer encoding of natural witnesses by sums of four squares, choose a polynomial $G\in\mathbf Z[z_1,\ldots,z_r]$ of degree $b_0\ge1$ such that
$$
 W=\{(z_1,\ldots,z_k): z_1,\ldots,z_r\in\mathbf Z,\ G(z_1,\ldots,z_r)=0\}.
$$
Adding a dummy variable if necessary handles constant tests.

Let $q\in K'(\mathbf Q)$ be the image of $(T,O,\ldots,O)$ under the quotient and $\Psi$. The quotient is étale there, and $q$ is smooth. A section (2) passes through $q$ exactly when $[a_i]T+T_i=O$ for each $i$. Since $T$ has order three and $T_i$ has order dividing two, this forces $T_i=O$ and $a_i=3z_i$ with $z_i\in\mathbf Z$. The converse holds as well.

Choose a nonzero invariant differential $\omega$ on $E$ over $\mathbf Q$. At $q$ use the étale lift $(T,O,\ldots,O)$ to specify cotangent vectors. Choose rational functions $t,u_1,\ldots,u_r$ regular on an open containing $q$ and the four points $c_\delta$ such that
$$
 t(q)=u_i(q)=0,\qquad
 dt(q)=\omega_X,\qquad du_i(q)=\tfrac13\omega_{Y_i},
 \qquad t(c_\delta)=1.
$$
Such functions exist over $\mathbf Q$ by choosing an affine chart containing the finite set and using the Chinese remainder theorem on the first infinitesimal neighbourhood of $q$ and the reduced union of the $c_\delta$. On the section with slopes $3z_i$, $t$ vanishes simply at $q$ because the first projection is étale there. The pullback of an invariant differential by multiplication by $3z_i$ is $3z_i\omega$. Hence
$$
 \left.\frac{u_i}{t}\right|_{q,\ \mathrm{section}}=z_i .
$$

Take the following graph closure as $Z$ in Section 4:
$$
 K'\dashrightarrow \mathbf P^1\times\mathbf P^k,\qquad
 \left(
  [t^{b_0}:G^{\rm hom}(t,u_1,\ldots,u_r)],\
  [t:u_1:\cdots:u_k]
 \right),
$$
where $G^{\rm hom}(t,u)=t^{b_0}G(u/t)$. This rational map is regular near each $c_\delta$, and every section through $q$ as above meets its domain generically. At $q$ its lift has the unique value
$$
 \big([1:G(z_1,\ldots,z_r)],\ [1:z_1:\cdots:z_k]\big).
 \tag{3}
$$

Take $o$ to be the unique lift of $c_{\lambda(O)}$, a rational point. Every lifted section through $q$ contains it. It follows from (3) and the section criterion that smooth rational curves in $Z$ through $o$ and $(q,[1:0],[1:z])$ are in bijection with integral solutions of $G=0$ with first $k$ coordinates $z$. In one direction, the two base values are distinct, forcing horizontality. The inverse projection to $K$ over the nonspecial value $\lambda(T)$ forces the section through $q$, and (3) then fixes its mark. In the other direction the section attached to a solution lifts to a closed immersion as proved above. Uniqueness follows by taking the lift with first coordinate $X$ in (2) over a general base value. Every successful section and its lift are defined over $\mathbf Q$.

## 6. A linear space of inputs and the two-line chain

Embed $K'\times\mathbf P^1\times\mathbf P^k$ by a product of a very ample embedding of $K'$ with the given linear embeddings of the two projective spaces, followed by Segre. The space
$$
 L=\{q\}\times\{[1:0]\}\times\mathbf P^k
$$
is linear. Choose a rational point $p_\infty$ of its hyperplane at infinity and let $\ell$ be the projective line from $o$ to $p_\infty$. Put $S=Z\cup L\cup\ell$ with reduced structure. Every affine mark in $L$ is connected to $o$ by $\ell$ followed by a line in $L$. However, an irreducible curve in this finite union must lie in one member. It cannot join $o$ to an affine mark while contained in $L$ or $\ell$, since $o\notin L$ and $\ell\cap L=\{p_\infty\}$. Thus it must lie in $Z$. The added pieces also ensure that all input marks exist, whether or not they arise from sections.

Use the all-degrees containment estimate of [2] to embed $S$ by a linear enlargement into a smooth hypersurface over $\mathbf Q$ of ample canonical bundle having every geometric rational curve in $S$. The same estimate is supplied in the companion argument [3]. A smooth curve in $H$ lying set-theoretically in $S$ factors through it as a closed immersion because it is reduced. Conversely a smooth embedded curve of $S$ stays one in $H$. This proves (1) over $\mathbf C$, and the geometric argument works over every algebraically closed extension of $\mathbf Q$. All successful sections are already rational over $\mathbf Q$, giving the claimed field independence on integer marks.

Taking $k=1$ and a computably enumerable complete subset of $\mathbf N$ gives the decision statement. There can be no recursive bound in terms of input length for the least degree of a successful smooth curve: at fixed degree, basepoint-free binary forms, the two marked images and the closed-immersion condition are decidable over the algebraic closure by elimination. In characteristic zero the last condition can be imposed by requiring injectivity on geometric points and a nonzero differential everywhere, using properness. Thus the two-line boundary witness in the stable-map problem coexists with an unbounded and undecidable smooth-curve incidence test.

## References and limitations

1. Yu. V. Matiyasevich, [Diophantine representation of enumerable predicates](https://doi.org/10.1070/IM1971v005n01ABEH001004), *Math. USSR-Izv.* 5 (1971), 1–28.
2. *Rational curves of every degree on a single smooth hypersurface*, research manuscript, §1. Only relative containment of geometric rational curves is used.
3. Companion argument, *All low-genus stable maps and all entire curves on one smooth hypersurface*, §§2–4, which includes the geometric containment proof.
4. [Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface](https://hexagonmath.org/2612.00619v1), §§7 and 25, and [Undecidable connectivity by rational curves on a fixed smooth projective variety](https://hexagonmath.org/2612.00539v1), on the bounded-degree and finite-chain versions.

Here “one smooth rational curve” concerns the image as an embedded smooth curve. A stable map with a smooth domain can have a singular image. The argument distinguishing the four special fibres requires an injective map of the normalization to its image.


---

# All low-genus stable maps and all entire curves on one smooth hypersurface

*Research note in characteristic zero. The written arguments await independent review. No claim of priority is made.*

## 1. Result

Let $S\subset\mathbf P^q$ be a projective scheme over a characteristic-zero field $k$. Choose $N\ge 5$ with $N>q+\dim S$ and include this space linearly in $\mathbf P^N$. Fix any integer $g_0\ge1$.

**Theorem.** In every sufficiently large degree there is a smooth hypersurface $H\subset\mathbf P^N$ over $k$ containing $S$ such that

$$
 \overline{\mathcal M}_{g,n}(S,e)
 \ \xrightarrow{\ \sim\ }\
 \overline{\mathcal M}_{g,n}(H,e)
 \qquad (0\le g\le g_0,\ n\ge0,\ e\ge1).
$$

These are the classical stacks, including the full structure over nonreduced bases. One hypersurface works for all the indicated degrees and markings simultaneously. Even for curves of arbitrary genus, a nonconstant map to $H$ from a connected nodal family factors through $S$ near any base point at which at least one component maps nonconstantly and **each nonconstant component has reduced image of geometric genus at most $g_0$**. The genera and degrees of covers of those images may be arbitrarily large.

For every embedding of $k$ into $\mathbf C$, every nonconstant holomorphic map $\mathbf C\to H(\mathbf C)$ also factors through $S$. Thus for an arbitrary complex projective scheme, the inclusion induces equality of the sets of nonconstant entire curves. In particular, the reduced complex spaces underlying $H$ and $S$ are Brody hyperbolic simultaneously.

For example, take $S=W\times\mathbf P^1$ in a Segre embedding, with arbitrary projective $W$. The union of the images of nonconstant entire curves on $H$ is **exactly** $W(\mathbf C)\times\mathbf P^1(\mathbf C)$, since these points are all on the ruling lines. If $W$ has no rational curves, the entire genus-zero tower in degree $e$ is
$$
 W\times\overline{\mathcal M}_{0,n}(\mathbf P^1,e).
$$
Indeed every geometric component projects constantly to $W$, and the projection descends to the base by properness and the universal equality $\pi_*\mathcal O=\mathcal O$ for families of connected nodal curves. These two examples concern, respectively, the point set swept out by entire maps and the scheme structure of the classical algebraic mapping problem.

The proof combines the Wronskian and forest argument of [2] with descent of relations from arbitrary covers and a first nonzero coefficient calculation in families. Cartan's second main theorem supplies the entire-curve counterpart. The image confinement argument in [2] already handles geometric rational and elliptic curves. The extra issue for classical stacks is that even a family supported on $S$ can a priori move in nilpotent normal directions.

## 2. Choosing the equation

Choose $a\ge1$ so that $V=H^0(\mathbf P^N,\mathcal I_S(a))$ generates the twisted ideal sheaf. Fix a basis $G_1,\ldots,G_r$ and choose $m\ge r+5N+2$. Set
$$
 A=m^2(a+3)+a+2,\qquad B=3m^2+2,
 \qquad D>NA+NB\max(g_0-1,0).
$$
The equation has degree $D+a$ and is
$$
 F=\sum_{i=1}^m F_i L_i^D,\qquad
 F_i=\sum_{j=1}^r c_{ij}G_j .
$$
We impose the following conditions.

1. Every $N+1$ of the linear forms $L_i$ are independent.
2. For every forest of $2N-1$ edges on these indices, no line has nonzero restrictions of all the forms at used vertices and proportional restrictions across each edge.
3. Every $r$ rows of $(c_{ij})$ are independent, and $H=V(F)$ is smooth.

For the second condition fix a line and root each tree. Restrictions of the linear forms to the line vary independently among binary linear forms. Each nonroot must be a nonzero multiple of its parent's nonzero restriction, giving one condition per edge. Lines vary in dimension $2N-2$, so the closure of this bad incidence projects into a proper closed subset after taking closure. There are finitely many forests. Fix linear forms satisfying the first two conditions. Off $S$ the varying $F_i$ give a basepoint-free system, so Bertini gives smoothness there. At a point of $S$ some $L_i$ is nonzero, and varying $F_i$ supplies at least $N-q>\dim S$ independent normal derivatives using the new coordinates. Smoothness follows by dimension count. These finitely many open conditions have a simultaneous solution over the infinite field $k$. Their geometric exclusions persist after field extensions.

## 3. A bound on arbitrary relations on a curve

Work over any algebraically closed extension. Let $Y$ be an integral curve of degree $e>0$ in $\mathbf P^N$, with normalization $C$ of genus $g$ and map $\gamma:C\to\mathbf P^N$. Put $l_i=\gamma^*L_i$ and $g_+=\max(g-1,0)$. Suppose $w_1,\ldots,w_r$ are sections of one line bundle of degree $M=ae+2g$ on $C$, not all zero, and
$$
 \sum_{i=1}^m f_i l_i^D=0,\qquad
 f_i=\sum_j c_{ij}w_j . \tag{1}
$$
We claim that
$$
 (D-NA)e\le NB g_+. \tag{2}
$$

At most $r-1$ of the $f_i$ vanish identically, and at most $N$ of the $l_i$ do. Join two surviving indices if they occur in a common minimal linear dependence of the nonzero terms over the constant field. No vertex is isolated since each term lies in the span of the others. There are more than $4N$ vertices, so take $2N-1$ edges of a spanning forest.

For each edge choose a minimal dependence of size $s$ containing it. Subtract the common zero divisor of its terms. The resulting sections $T_i$ of one line bundle of degree $b$ have no common zero. If $n_i$ counts their distinct zeros then
$$
 b\le(s-2)\sum_i n_i+(s-1)(s-2)(g-1).
$$
Indeed, any $s-1$ terms form a basis of the span. Their Wronskian has degree $(s-1)b+(s-1)(s-2)(g-1)$ and is nonzero by characteristic zero, as is seen by choosing distinct leading orders in a local parameter and using the Vandermonde determinant. The degree follows by the triangular change of rows under a change of parameter or local frame. At any point omit a term nonzero there. The remaining terms of orders $v_i$ contribute at least $\sum_i\max(0,v_i-s+2)$ to the order of the Wronskian. The choice of basis changes it by a nonzero constant. Summing proves the inequality, including the proportional case $s=2$ where $b=0$.

Each $n_i\le M+e$. The ratio of two terms of the dependence has pole degree at most $b$, and that of the sections $f_j/f_i$ has pole degree at most $M$. Hence on each retained edge
$$
 D\deg(l_i/l_j)\le b+M
 \le m^2(M+e)+m^2 g_++M\le Ae+Bg_+,
$$
using $M\le(a+2)e+2g_+$.

Represent each ratio by $u/v$ from a basepoint-free pair of sections of a line bundle of its degree, allowing constant pairs. The rows $vL_i-uL_j$ annihilate the generic point of $\gamma$ and have rank $N$ over the function field. Otherwise the projective kernel contains a line through that point, violating condition 2 since the used linear forms do not vanish there. Choose $N$ independent rows. Their signed maximal minors give the coordinates of $\gamma$ generically, as sections of the tensor product of the row bundles. Removing their common zeros gives the same morphism on the proper smooth curve. Thus $e$ is at most the sum of the corresponding $N$ ratio degrees. This gives (2), which excludes (1) when $g\le g_0$.

## 4. Descent from covers and formal factorization

Suppose a finite cover $\rho:C'\to C$ from a smooth integral projective curve admits a nonzero tuple of sections $u_j$ of $\rho^*\gamma^*\mathcal O(a)$ satisfying
$$
 \sum_{i,j} c_{ij} u_j\,\rho^*l_i^D=0. \tag{3}
$$
Let $E$ be the subsheaf of $\rho_*\rho^*\gamma^*\mathcal O(a)$ generated by these sections. It is a vector bundle of positive rank $b'$. Twisting it by the inverse of any line bundle of degree $ae+1$ leaves no sections by the projection formula and negative degree upstairs. Riemann–Roch yields $\deg E\le b'(ae+g)$. For a line bundle $T$ of degree $ae+2g$ this gives $\chi(E^\vee\otimes T)\ge b'$. Choose a nonzero map $E\to T$. Its values $w_j$ on the generators are not all zero and satisfy (1), since (3) holds in $E\otimes\gamma^*\mathcal O(D)$ by the projection formula. Consequently (3) too is impossible for $g\le g_0$.

Now consider a map from a proper flat finitely presented family of connected nodal curves to $H$. At the chosen base point work over a Noetherian local ring $(R,\mathfrak m)$ first. If the pulled-back $G_j$ do not all vanish to every order over the special fibre, choose the first nonzero layer modulo $\mathfrak m^{p+1}$, $p\ge0$. Flatness identifies this layer of the pulled-back line bundle with its special fibre tensored with $\mathfrak m^p/\mathfrak m^{p+1}$. Extend to a geometric residue field and choose a linear functional on the second factor keeping some section nonzero. The equation of $H$ now yields (3) on the geometric special fibre, with $l_i$ interpreted by pullback. On a contracted component all the sections are constant, so vanishing on every nonconstant component would propagate over the connected reduced curve. Normalize a nonconstant component with a nonzero section. Its map factors through a finite cover of the normalization of its reduced image. This contradicts Section 3 and the descent argument.

All layers therefore vanish. Krull intersection in the local rings of the total space along the fibre and properness give factorization through $S$ over an open neighbourhood. Noetherian approximation of the proper flat family and the map extends this argument to arbitrary bases [5], since only the geometry of the selected fibre enters. Each component of a connected nodal curve of arithmetic genus at most $g_0$ has normalization of genus at most $g_0$, and Riemann–Hurwitz gives the same upper bound for the geometric genus of its nonconstant image. Applying the argument at every point proves the stack assertion. Closed immersion of targets preserves stability and all automorphisms.

## 5. Entire curves on the same hypersurface

Over the complex numbers suppose a nonconstant entire curve $f : \mathbf C\to H$ has image outside $S$ at some point. A rational parametrization would extend to the projective line, already excluded. Hence $f$ is transcendental. Write $T_f(R)$ for its Nevanlinna characteristic. We use the first main theorem, the elementary characteristic inequalities for products and projective coordinates, and Cartan's truncated second main theorem [3].

Use a reduced entire lift of $f$ and the terms $F_i(f)L_i(f)^D$. There are again more than $4N$ surviving terms and the same forest argument applies. For a minimal dependence of size $s\ge3$, after removing common zeros, the projective tuple of its terms gives a linearly nondegenerate curve $p$ in the relation hyperplane $\mathbf P^{s-2}$. The $s$ coordinate hyperplanes there are in general position by minimality. Cartan gives
$$
 T_p(R)\le\sum_i N^{[s-2]}_i(R)+o(T_f(R))
 \le s(s-2)(a+1)T_f(R)+o(T_f(R)).
$$
Indeed the remaining zeros come from $F_i(f)$ or $L_i(f)$, so the first main theorem bounds their distinct counting functions by $(a+1)T_f+O(1)$. Also $T_p\le(D+a)T_f+O(1)$ by the homogeneous formula. A rational $p$ contributes only $O(\log R)=o(T_f)$ and can be treated separately. For transcendental $p$ the usual error $O(\log^+ T_p+\log R)$ outside a set of finite measure is $o(T_f)$ because $T_f/\log R\to\infty$. Only finitely many such exceptions are needed. For $s=2$ the ratio of the terms is constant.

On any retained edge the characteristic of the ratio of its terms is at most $T_p+O(1)$. The ratio $F_j(f)/F_i(f)$ costs at most $aT_f+O(1)$. Thus
$$
 D T_{L_i(f)/L_j(f)}(R)
 \le [m^2(a+1)+a] T_f(R)+o(T_f(R)).
$$
The $N$ independent rows from Section 3 work over the field of meromorphic functions. Their minors give $f$ by multihomogeneous polynomials of degree one in each of the $N$ chosen ratio pairs. Hence $T_f$ is at most the sum of their characteristics plus $O(1)$. Both this inequality and the preceding coordinate bounds follow from the norm bound on homogeneous polynomials applied to reduced lifts, since removing common zeros only decreases characteristic up to a bounded constant. Consequently $D\le N[m^2(a+1)+a]$ on taking limits outside the exceptional sets. This contradicts our choice of $D$ and proves the assertion.

## Sources and limitations

1. [Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface](https://hexagonmath.org/2612.00619v1), especially §7.
2. *Rational curves of every degree on a single smooth hypersurface*, research manuscript, §1. We use its choice of linear forms, minimal-dependence estimate and reconstruction by a forest. The proof here gives the details for arbitrary relation sections and the analytic variant.
3. H. Cartan, *Sur les zéros des combinaisons linéaires de p fonctions holomorphes données*, Mathematica (Cluj) **7** (1933), 5–31. See also S. D. Quang, [Degeneracy second main theorems for meromorphic mappings into projective varieties with hypersurfaces](https://arxiv.org/abs/1610.03951), Theorem A.
4. B. Shiffman and M. Zaidenberg, [Hyperbolic hypersurfaces in projective space of Fermat–Waring type](https://arxiv.org/abs/math/0101126), for earlier use of large powers of linear forms in constructing hyperbolic hypersurfaces.
5. The Stacks Project, [Limits of schemes](https://stacks.math.columbia.edu/download/limits.pdf), Lemmas 8.7, 10.1 and 13.1 in the linked chapter.

The analytic assertion is about actual entire maps. It imposes no equality of infinitesimal analytic mapping spaces or of Kobayashi pseudodistances. The algebraic assertion concerns ordinary stable-map stacks and does not identify virtual classes.
