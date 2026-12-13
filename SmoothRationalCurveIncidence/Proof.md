# Undecidable incidence for one smooth rational curve on a fixed smooth hypersurface

*Proposed proof, pending independent verification. The arithmetic input is the classical Davis–Putnam–Robinson–Matiyasevich theorem over the integers. No theorem on Hilbert’s tenth problem over the rationals is needed.*

## 1. Statement

There exist a fixed smooth projective hypersurface $H/\mathbf Q$ of ample canonical bundle, fixed closed subvarieties $Z_1,\ldots,Z_s$ and one algebraic family of closed subsets $Z(p)$ parametrized by an elliptic curve $E/\mathbf Q$, with a nontorsion rational point $P$, such that the following set of nonnegative integers is computably enumerable complete:
$$
 \{n : \text{one smooth rational curve in }H_{\mathbf C}
        \text{ meets every }Z_i\text{ and }Z([n]P)\}.
$$
All successful geometric curves are defined over $\mathbf Q$ and have rational points witnessing the required incidences. The same decision set is obtained after every field extension of $\mathbf Q$.

The curve must be a smooth embedded copy of the projective line over the algebraic closure. Its degree is unrestricted. The proof does not apply to chains or to arbitrary singular rational images. In fact injectivity of the normalization map to the target is the key to recovering an integer.

We first prove a stronger arithmetic dictionary. A finite system of addition, multiplication, equality and integer constant gates has its integral solutions in bijection with the smooth geometric rational curves meeting the associated closed conditions. Only one condition changes when a single specified integer input varies.

## 2. A modification of a Kummer quotient

Use $E:y^2+y=x^3-x$ with $P=(0,0)$, origin $O$ and $\operatorname{End}_{\mathbf C}(E)=\mathbf Z$ [1]. Write $\lambda:E\to E/\{\pm1\}=\mathbf P^1$ for the quotient, and $\Delta=\lambda(E[2])$ for the four geometric branch values. For $r$ arithmetic variables put
$$
 A=E^{r+1},\qquad K=A/\{\pm1\},
$$
using simultaneous negation on all coordinates $(X,Y_1,\ldots,Y_r)$. The quotient is a normal projective variety. There is a finite map
$$
 \nu:K\longrightarrow(\mathbf P^1)^{r+1}
$$
induced by the individual quotients. Write $x:K\to\mathbf P^1$ for its first coordinate. The double cover $A\to K$ is étale away from the images of $A[2]$.

Let $F=x^{-1}(\Delta)$ with reduced structure. Choose $L$ to be a high power of $\nu^*\mathcal O(1,\ldots,1)$, an ample bundle. It has a section $s$ obtained by taking the corresponding power of the product of linear forms vanishing at $\lambda(P)$ in each factor. In particular $s$ is nonzero at every image of a tuple of torsion points, of any orders. Let $W=H^0(K,\mathcal I_F\otimes L)$, and choose the power high enough that the system $W$ has no base points off $F$ and embeds $K\setminus F$ as a locally closed subscheme there. For the latter assertion, choose a lower power generating the twisted ideal and multiply its sections by a very ample system of the complementary power. On any open with one generator nonzero, the resulting coordinates recover the very ample embedding.

For a basis $w_1,\ldots,w_M$ of $W$ take the rational map
$$
 \Psi:K\dashrightarrow\mathbf P^1\times\mathbf P^M,\qquad
 z\longmapsto \big(x(z),[s(z):w_1(z):\cdots:w_M(z)]\big).
$$
Let $K'$ be the reduced projective closure of its image, with first projection $x'$. Over the complement of $\Delta$ this is an isomorphism from the corresponding open of $K$. Indeed the map is defined there, separates points with a regular inverse as above, and is proper relative to that base open. For $z\in F$ with $s(z)\ne0$ the image is the single point
$$
 c_{x(z)}=(x(z),[1:0:\cdots:0]).
$$
We require no description of the other points created over $F$ by the indeterminacy of $\Psi$.

## 3. Every smooth horizontal rational curve is a section

Work over an algebraically closed extension of characteristic zero. Let $C\simeq\mathbf P^1$ be a smooth embedded rational curve in $K'$ such that $x'|_C$ is nonconstant. Inverting $\Psi$ off the four exceptional fibres and using properness extends the inverse to a morphism $\gamma:C\to K$. It satisfies $x\gamma=x'|_C$. Wherever $\Psi$ is defined on $\gamma$, the composite $\Psi\gamma$ agrees with the original inclusion, by separatedness.

Pull the double cover $A\to K$ back over the generic point of $C$ and normalize $C$ in the resulting quadratic algebra. The cover cannot split. A split cover would give a rational lift $C\dashrightarrow A$, hence a morphism to the abelian variety $A$, necessarily constant. Thus we obtain a smooth connected double cover $\rho:D\to C$ and a morphism $f:D\to A$ by properness.

Branch points can only occur where $\gamma$ hits an image of $A[2]$. At every such point $s$ is nonzero, so the original curve passes through $c_\delta$ for some $\delta\in\Delta$. Since $C$ is embedded, there are at most four such points on $C$. Riemann–Hurwitz gives $g(D)\le1$. The morphism $f$ is nonconstant, so $g(D)=1$ and the cover branches at exactly four points.

Choose a ramification point as origin on $D$. Its image in $A$ is a two-torsion point and $f$ is a translate of a homomorphism by rigidity. The first coordinate of its homomorphism part is an isogeny, since $x\gamma$ is nonconstant. It follows that **every** point of $D$ lying above a point of $C$ with $x'|_C$ in $\Delta$ is torsion. In fact the first coordinate is two-torsion, and inverse images of torsion under an isogeny are torsion. Consequently all coordinates of its $f$-image are torsion.

This proves that the possible indeterminacy of $\Psi$ is avoided at *every* point of $\gamma(C)$ over $\Delta$. Each of these four fibres on $C$ contains just the single point mapping to $c_\delta$, by injectivity. If $x'|_C$ has degree $h$, those four fibres contribute $4(h-1)$ to its ramification, at most $2h-2$ by Riemann–Hurwitz. Thus $h=1$.

Now $\lambda\circ f_X=x'|_C\circ\rho$ has degree two, where $f_X$ is the first coordinate. Hence $f_X:D\to E$ has degree one. Identifying $D$ with $E$ by this coordinate, the remaining components have the form
$$
 Y_i=[n_i]X+T_i,\qquad n_i\in\mathbf Z,\quad T_i\in E[2].
 \tag{1}
$$
Indeed every morphism $E\to E$ is an integral multiplication followed by a translation. The nontrivial deck transformation acts by simultaneous negation on the generic lift, hence everywhere. This forces $T_i=-T_i$.

Conversely every tuple (1) gives a smooth embedded rational curve in $K'$. The graph descends through negation to a map from $E/\{\pm1\}$ into $K$, avoiding the indeterminacy of $\Psi$ since all coordinates at the four branch values are torsion. Its image in $K'$ is a section of $x'$, hence a closed immersion. A given section determines (1) uniquely, since at a general specified $X$ exactly one of the two simultaneous lifts has that first coordinate.

## 4. Arithmetic from closed incidences

Take the fixed projective target
$$
 S=K'\times E^r
$$
and call the coordinates in its second factor $B_1,\ldots,B_r$. A rational curve projects constantly to that factor, so a smooth embedded rational curve projects isomorphically onto its image in $K'$. Require it to meet both fibres $x'=\lambda(P)$ and $x'=\lambda([2]P)$. These are distinct and avoid $\Delta$, so the curve is horizontal.

We describe further closed loci via equations in $A\times E^r$. For each indicated system take the projective closure in $S$ of the image of its solutions **over the open base $\mathbf P^1\setminus\Delta$** under the quotient followed by $\Psi$ and the identity on the $B$ coordinates. Over that open, the map is finite, so the closure gives exactly the stated image there. Any point in the closure still satisfies the projected equation for the first coordinate $x'$ whenever that equation is closed on $S$.

First, for each $i$, require contact with both loci
$$
 (X=P,\ Y_i=B_i),\qquad
 (X=[2]P,\ Y_i=[2]B_i).
 \tag{2}
$$
For a section (1) these equations mean
$$
 [n_i]P+T_i=B_i,\qquad [2n_i]P+T_i=[2]B_i.
$$
At a prescribed nonbranch first coordinate $X$ there is no sign ambiguity because choosing $X$ selects one lift. Therefore $T_i=O$ and $B_i=[n_i]P$.

A constant gate $n_i=c$ is imposed by meeting the closed subset $B_i=[c]P$. An addition $n_i+n_j=n_k$ or an equality uses $B_i+B_j=B_k$ or $B_i=B_j$. These are exact because $P$ is nontorsion. For a multiplication $n_i n_j=n_k$ use two closed loci as above, one for each $a=1,2$:
$$
 X=B_j+[a]P,\qquad Y_i=B_k+[a]B_i .
 \tag{3}
$$
The projected first-coordinate equation $x'=\lambda(B_j+[a]P)$ holds even on the closure. At least one of $[n_j+1]P,[n_j+2]P$ is nonzero and nontorsion. For that choice of $a$, the contact lies off the exceptional fibres and gives
$$
 [n_i(n_j+a)]P=[n_k+a n_i]P.
$$
This is the desired multiplication.

Conversely, an integer solution gives both required contacts. The only exceptional case is $n_j=-a$, so that $X=O$ and $B_k+[a]B_i=O$. The section at this parameter is the image of the tuple with $X=Y_1=\cdots=Y_r=O$. This point belongs to the indicated closure. Indeed, vary $B_j$ on $E$ with the other $B$ coordinates fixed, put $X=B_j+[a]P$, set $Y_i=B_k+[a]B_i$ and keep every other $Y$ zero. This obeys the two equations, even for repeated gate indices. At the specified central parameter all the $A$ coordinates are zero, where $\Psi$ is defined, and away from finitely many parameters $x$ is nonbranch. This proves closure membership. The loci from (3) are geometrically irreducible, since before taking the image their two equations solve for $X,Y_i$ in a product of elliptic curves. The same holds for (2), and the remaining constant and linear gate loci are products with connected translates when addition gates use fresh output variables. All incidences are fixed over $\mathbf Q$ except the one input constant gate.

We have proved the claimed bijection with integer solutions. In particular every geometric witnessing curve is defined over $\mathbf Q$. Its section maps a rational parameter to a rational point, so all contacts in the construction have rational witnesses.

## 5. From the projective target to a smooth hypersurface

Choose once a Diophantine system representing a computably enumerable complete set of nonnegative integers [2]. Use one variable assigned the integer input and express the rest by addition, multiplication, equality and constant gates. With $r$ and the list now fixed, the only varying condition is $B_i=[n]P$. It is the fibre of the projection to the corresponding copy of $E$, viewed as a closed family of subsets of $S$.

Embed $S$ projectively over $\mathbf Q$ and use the characteristic-zero all-degrees confinement argument [3] to obtain a smooth hypersurface $H/\mathbf Q$ of ample canonical bundle containing it, with all geometric rational curves lying in $S$. Every closed incidence subset of $S$ is closed in $H$. A smooth embedded rational curve lying set-theoretically in $S$ factors through it as a closed immersion, since its source is reduced. Conversely a closed immersion in $S$ stays one in $H$. Thus the decision problem on $H$ is exactly the one just proved on $S$. The argument works over every algebraically closed extension of $\mathbf Q$, and every positive instance already has a witness over $\mathbf Q$. This proves the theorem.

## References

1. The LMFDB, [elliptic curve 37.a1](https://www.lmfdb.org/EllipticCurve/Q/37/a/1). We use absence of complex multiplication and the infinite order of $(0,0)$.
2. Yu. V. Matiyasevich, [Diophantine representation of enumerable predicates](https://doi.org/10.1070/IM1971v005n01ABEH001004), *Math. USSR-Izv.* 5 (1971), 1–28.
3. *Rational curves of every degree on a single smooth hypersurface*, research manuscript, §1. The geometric estimate and construction are reproduced in *All low-genus stable maps and all entire curves on one smooth hypersurface*. This uses only the geometric containment part of that argument.
4. [Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface](https://hexagonmath.org/2612.00619v1), for earlier fixed-degree incidence and line chains.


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
