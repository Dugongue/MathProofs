# Undecidable incidence for a single elliptic curve on a hypersurface with no rational curves

*Proposed research argument. The geometric completeness statement uses the Diophantine definition of the integers in the rationals of Bhargava and Burungale [2]. The rationally defined curve statement is independent of [2]. The abelian-variety proof is independent of any hypersurface construction.*

## 1. Main result

There is a fixed power $A$ of the elliptic curve $E:y^2+y=x^3-x$ over $\mathbf Q$, with a finite list of translates of connected codimension-two abelian subvarieties of $A$, such that the following problem is computably enumerable complete. Only one translate varies, by an integer multiple of a fixed rational point. Given that integer, decide whether **one smooth integral genus-one curve over $\mathbf C$ meets every member of the list**.

The same inputs have a positive answer if one instead asks for a smooth genus-one curve defined over $\mathbf Q$ with rational points witnessing each incidence. A positive instance even has a graph over the first factor $E$. The degree of the sought curve is unrestricted.

By the all-degrees confinement construction [4] this holds inside one smooth hypersurface $H/\mathbf Q$ of ample canonical bundle with **no geometric rational curves**. The subvarieties are smooth subvarieties of $H$, of codimension two in the embedded $A$. Every geometric genus-one curve in $H$ is a translate of an elliptic subgroup of $A$.

There is a more precise dictionary. For an arbitrary integral arithmetic circuit with the gates below, its associated list has a geometric genus-one curve exactly when the circuit has a rational solution. Its genus-one curves defined over $\mathbf Q$ are in bijection with the integral solutions, with one geometric image per solution. This dictionary uses neither [2] nor the hypersurface theorem.

## 2. The list of incidence conditions

Write $O$ for the origin of $E$ and $P=(0,0)$. We use the calculations $\operatorname{End}_{\mathbf C} E=\mathbf Z$ and $E(\mathbf Q)=\mathbf Z P$ [1]. In particular $P$ is nontorsion. Use $r\ge1$ scalar variables $s_1,\ldots,s_r$. Allow equations assigning an integer constant, additions $s_i+s_j=s_k$ with a fresh output, and products $s_i s_j=s_k$. Also allow equalities between distinct variables. General polynomial systems can be put in this form by recording every intermediate value. Negatives can be computed with the constant $-1$.

In $A=E^{1+2r}$ use coordinates $(X,Y_1,\ldots,Y_r,B_1,\ldots,B_r)$. For each $i$ require the curve to meet all three sets
$$
 (X=O,\ Y_i=O),\qquad (X=P,\ B_i=Y_i),\qquad
 (X=[2]P,\ [2]B_i=Y_i).
 \tag{1}
$$
For each gate add one more required incidence.

| Equation | Required translate |
|---|---|
| $s_i=c$ | $X=P,\ Y_i=[c]P$ |
| $s_i=s_j$ | $X=P,\ Y_i=Y_j$ |
| $s_i+s_j=s_k$ | $X=P,\ Y_i+Y_j=Y_k$ |
| $s_i s_j=s_k$ | $X=B_j,\ Y_i=B_k$ |

Each displayed pair defines a smooth translate of a connected abelian subvariety of codimension two. Indeed two coordinates are eliminated with unit coefficient, leaving a product of copies of $E$. The intersection points for different rows are allowed to be different. If the input integer $n$ is assigned once to one variable and all later uses refer to that variable, exactly one translate varies.

## 3. Reading a rational solution from any geometric curve

Let $C$ be a smooth integral complex genus-one curve meeting the list. Condition (1) makes the projection $X:C\to E$ nonconstant. Choose a point of $C$ as origin. Every component map to $E$ is a translate of a homomorphism, by rigidity for elliptic curves. The homomorphism part of $X$ is an isogeny. Since $\operatorname{End}^0(E)=\mathbf Q$, every other homomorphism part is a rational multiple of that of $X$ in $\operatorname{Hom}(C,E)\otimes\mathbf Q$. Equivalently, compose with the inverse isogeny in the rational isogeny category.

Write $\langle z\rangle$ for the image in the rational vector space $E(\mathbf C)\otimes_{\mathbf Z}\mathbf Q$. There exist rational slopes $s_i,t_i$ and constant vectors $u_i,v_i$ such that along the curve
$$
 \langle Y_i\rangle=s_i\langle X\rangle+u_i,\qquad
 \langle B_i\rangle=t_i\langle X\rangle+v_i .
$$
The three incidences in (1) imply successively
$$
 u_i=0,\quad t_i\langle P\rangle+v_i=s_i\langle P\rangle,
 \quad 2t_i\langle P\rangle+v_i=s_i\langle P\rangle .
$$
Thus $t_i=0$ and $v_i=s_i\langle P\rangle$ since $\langle P\rangle\ne0$. The map $B_i$ is genuinely constant: its homomorphism part vanishes in the rational Hom space and that Hom group is torsion-free. In ordinary words, the three contacts transfer each slope to a constant point, up to torsion.

The addition, equality and constant incidences immediately give their scalar equations. At a product incidence,
$$
 \langle X\rangle=s_j\langle P\rangle,\qquad
 s_i s_j\langle P\rangle=\langle Y_i\rangle
 =\langle B_k\rangle=s_k\langle P\rangle.
$$
This forces $s_i s_j=s_k$. Torsion causes no false solutions.

## 4. Realizing rational solutions, and exact descent over the rationals

For a rational solution choose a common positive denominator $D$ and a point $Q\in E(\overline{\mathbf Q})$ with $[D]Q=P$. The image of
$$
 T\longmapsto
 \left([D]T,\ ([Ds_i]T)_i,\ ([Ds_i]Q)_i\right)
 \tag{2}
$$
is a smooth elliptic translate over $\overline{\mathbf Q}$. It satisfies (1) at $T=O,Q,[2]Q$. At a product gate choose $T$ with $[D]T=[Ds_j]Q$. An arbitrary division choice could introduce torsion, so choose the division coherently. Take $Q'$ with $[D]Q'=Q$ and set $T=[Ds_j]Q'$. Then
$$
 [D]T=[Ds_j]Q,\qquad
 [Ds_i]T=[D^2s_i s_j]Q'=[Ds_k]Q.
$$
All the remaining gates hold at $Q$. This proves the geometric equivalence.

If the curve is defined over $\mathbf Q$ and geometrically integral, each constant projection $B_i$ is a rational point. The Mordell–Weil calculation gives $s_i\in\mathbf Z$ from $\langle B_i\rangle=s_i\langle P\rangle$. Now $Y_i-[s_i]X$ is a constant morphism, and the first incidence in (1) makes it zero. The second makes $B_i=[s_i]P$ exactly. Since $X$ is surjective, the curve is the full graph
$$
 X\longmapsto (X,([s_i]X)_i,([s_i]P)_i).
$$
Conversely this graph realizes an integral solution, with rational incidence points by (2) for $D=1$. Different integral tuples give different graphs. Even without using the full Mordell–Weil calculation, requiring projection $X$ to have degree one forces integral slopes by the endomorphism calculation. That version is already equivalent to solving integer polynomial systems.

## 5. Matching the two decision problems on the same inputs

The Davis–Putnam–Robinson–Matiyasevich theorem [3] supplies an integer polynomial system with one numerical input and computably enumerable complete solubility over $\mathbf Z$. This alone proves completeness for curves defined over $\mathbf Q$.

To make the geometric and rational versions coincide, use a fixed polynomial $F(x,w)$ defining $\mathbf Z$ existentially in $\mathbf Q$ from [2]. Append the test $F(x,w)=0$ for each original integer unknown. In each such test replace every coordinate of $w$ by a fraction $a/b$, clear denominators, and impose separately
$$
 b^2-1=c_1^2+c_2^2+c_3^2+c_4^2 .
$$
Over $\mathbf Q$ this forces $b\ne0$, so any rational solution gives a genuine integer solution of the original system. Conversely for an original integer solution, write the supplied rational witnesses as fractions of integers. Every nonzero integer denominator admits the displayed integral certificate by Lagrange's four-square theorem. Thus the enlarged system has an integral solution whenever it has a rational solution. Pass to the gate form with integral intermediate values for integral inputs. The system is fixed except for the value in the single input gate.

The dictionary proves completeness with identical yes-instances for both versions. In particular, the existence of a geometric witness can be undecidable even under a guarantee that every successful input has a witness and incidence points defined over the rationals. No effective search bound on the degree of the least geometric witness can hold for all positive inputs. Indeed, at bounded degree the Hilbert scheme for smooth genus-one curves has polynomial $dt$ in each degree $d$, and smoothness, geometric integrality and the specified incidences are effective constructible conditions over the algebraic closure. Equivalently one can parametrize embeddings of smooth plane cubics by a bounded complete linear system and vary its coordinate sections.

## 6. The hypersurface and the analytic contrast

Embed $A$ projectively over $\mathbf Q$ and use the degree-independent characteristic-zero confinement estimate in [4], with $g_0=1$. Every geometric rational or elliptic curve of the resulting $H$ lies in $A$. An abelian variety contains no rational curves since invariant differentials span its cotangent spaces. Every image of a nonconstant map from a smooth genus-one curve is a smooth elliptic translate. This proves the ambient statement without changing the incidence problem.

There is no analogous obstruction to meeting this list by one holomorphic map from the complex line. Choose one complex point on each nonempty translate, lift the finite tuple to the vector-space universal cover of $A$, interpolate by a polynomial at distinct parameters, and compose with the covering map. The conditions $X=O$ and $X=P$ force nonconstancy. Thus the undecidability concerns a single algebraic genus-one curve even on instances always soluble by a single entire map.

## References and scope

1. The LMFDB, [elliptic curve 37.a1](https://www.lmfdb.org/EllipticCurve/Q/37/a/1). The page records the nonintegral $j$-invariant, no complex multiplication, trivial torsion and generator $(0,0)$.
2. M. Bhargava and A. Burungale, [A Diophantine definition of the integers in the rationals](https://arxiv.org/abs/2611.16130v2), preprint. The geometric hardness claim above uses the main theorem as an input.
3. Yu. V. Matiyasevich, [Diophantine representation of enumerable predicates](https://doi.org/10.1070/IM1971v005n01ABEH001004), *Math. USSR-Izv.* 5 (1971), 1–28.
4. *Rational curves of every degree on a single smooth hypersurface*, research manuscript, §1. The relative degree estimate is also reproduced in the companion argument *All low-genus stable maps and all entire curves on one smooth hypersurface*.
5. [Undecidable connectivity by rational curves on a fixed smooth projective variety](https://hexagonmath.org/2612.00539v1), for earlier arithmetic incidence using classes of chains. The incidence conditions above concern one genus-one image.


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
