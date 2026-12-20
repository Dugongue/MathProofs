# Prescribing arithmetic loci on pairwise nonisomorphic linear sections of one hypersurface

## 1. The theorem

Fix $b,r\ge1$. Call a field $E$ admissible if it is an extension of degree at most $b$ of a purely transcendental extension of $\mathbb Q$ of finite transcendence degree, possibly zero. Let $f:Y\to\mathbb P^r$ be any projective morphism over $\mathbb Q$.

**Theorem.** Assume the height estimate of OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem B including positivity in (1.2), December 11, 2026. In some fixed $\mathbb P^n$ and in every sufficiently large degree, there are a smooth hypersurface $H$, a closed immersion $i:Y\hookrightarrow H$ and independent linear forms $x_0,\ldots,x_r$ such that the following hold. Write $\Lambda_t$ for the codimension-$r$ linear space where the vector $x$ belongs to the line $t$, and $H_t=H\cap\Lambda_t$.

1. For every admissible $E$ and $t\in\mathbb P^r(E)$, $H_t$ is smooth, geometrically integral, of dimension at least three and has ample canonical bundle. The common base is smooth.
2. The map $i$ sends $Y_t$ into $H_t$ scheme-theoretically. For all these $E,t$ it identifies
$$
 Y_t(E)\ \simeq\ H_t(E).
$$
In fact $H(E)=i(Y(E))$, and the projection by $x$ is defined on this entire point set and agrees there with $f$.
3. Over every algebraically closed field of characteristic zero, all smooth members have trivial automorphism group and no two different smooth members are isomorphic. The ambient hypersurface can also be taken to have trivial geometric automorphism group.
4. The base has points at every completion of $\mathbb Q$ and a zero-cycle of degree one. For every number field over which a member is smooth, every adelic point on it survives the étale Brauer–Manin obstruction.
5. On any prescribed finite list of rational projective lines in the parameter space the resulting pencils are Lefschetz.

The construction of a linear system with the geometric properties, including the absence of singular members at every admissible parameter, is unconditional. Only exclusion of extraneous points uses the height input. The proof makes no effective claim about the degree threshold. One can allow the empty scheme as $Y$.

Blowing up the base of $H$ gives the family of sections as a projective morphism to $\mathbb P^r$. The blowup is the incidence variety by the regular sequence of base coordinates. No admissible point is changed by the blowup. Thus the theorem also preserves rational sections after base changes with admissible function field, in the sense of a bijection on points over that function field.

This combines a method for eliminating points on high-degree hypersurfaces with a single fixed linear projection in any parameter dimension. A local model in §3 excludes all low-degree critical values at once, without requiring the discriminant to be zero-dimensional. In §4 the same family separates even the abstract isomorphism classes of the smooth sections.

## 2. The prescribed locus

Use a closed embedding of $Y$ over the base into $\mathbb P^r\times\mathbb P^m$. There is a homogeneous rational form $Q$ on $\mathbb P^m$ without a zero in any field of degree at most $b$ over $\mathbb Q$. For example use recursively $A^{b+1}-2B^{b+1}$ on pairs of coordinates, padding with zeros to a power of two. A nonzero ratio solving the equation would have degree $b+1$ by Eisenstein. The same nonvanishing holds over admissible fields by specialization as explained in §6.

Embed the product by $\mathcal O(1,\deg Q)$. Take the $r+1$ independent linear coordinates induced by the sections $t_j Q$. They vanish in the required proportions on the corresponding fibres, including at the geometric zeros of $Q$. At all admissible points they give the original projection.

Add in a disjoint linear subspace a finite reduced scheme $Z$ as follows. Choose odd primes $q>p>b$ and three distinct rational primes $r_1,r_2,r_3$. On an affine line take the union of the roots of
$$
 X^p-r_1^{a_1}r_2^{a_2}r_3^{a_3}
 \quad(0\le a_i<p,\ (a_1,a_2,a_3)\ne0),
 \qquad X^q-r_1 .
$$
Valuations show that each point has degree $p$ or $q$, and both degrees occur. Over any completion the multiplicative group modulo $p$-th powers has dimension at most two over $\mathbb F_p$. At a finite prime the valuation contributes one dimension and units contribute at most one, by cyclicity of the residue group and Hensel lifting away from $p$, and the logarithm on principal units at $p$. At infinity every real number has an odd root. Dependence of the three prime classes gives a local point everywhere.

Extend the projection forms by zero on this new line. Write $T=i(Y)\sqcup Z$ inside a linear $\mathbb P^s$ with coordinates $(x_0,\ldots,x_r,y_1,\ldots,y_l)$, enlarging $l$ freely. Enlarge this space further by normal coordinates $z_0,z_1,\ldots,z_l$ and additional coordinates $w_j$ so that $n>2s+2r+4$. All normal coordinates vanish on $T$. The projection depends only on $x$.

## 3. A local model for every parameter of small degree

Use the prime 3 and put $M=\operatorname{lcm}_{1\le i\le b}(3^i-1)$. For large $d$ set
$$
 B(x)=\sum_{j=0}^r x_j^{d-1-jM}\prod_{i<j}(x_j^M-x_i^M).
$$
Take $d-1>rM$. In any residue field of size $3^i$ with $i\le b$, the first nonzero coordinate of a projective representative contributes a nonzero summand and every other summand vanishes. Thus $B(t)\ne0$ over every extension of $\mathbb Q_3$ of degree at most $b$, by normalizing coordinates and reducing.

Consider the form
$$
 G_0=z_0 B(x)+z_0^d+
      \sum_{i=1}^l (z_i y_i^{d-1}+z_i^d)+\sum_j w_j^d.
$$
It vanishes on the whole $\mathbb P^s$. On $\Lambda_t$ put $x=\lambda t$. With $B(t)\ne0$, the binary form $z_0 B(t)\lambda^{d-1}+z_0^d$ has no simultaneous derivative zero away from the origin in characteristic zero. The same is true of the other binary blocks and the single powers. Hence the section is geometrically smooth. Only the nonvanishing of $B$ is tested in the residue field.

The set of pairs of a form and a parameter giving a singular section is closed, by properness of the incidence with the singular point. Over a fixed finite extension of $\mathbb Q_3$ the parameter space of local points is compact. There are only finitely many such extensions of bounded degree up to isomorphism, by the classical finiteness theorem for local fields. Thus all rational forms in a sufficiently small 3-adic neighborhood of $G_0$ have smooth sections over all those parameter sets. This neighborhood may depend on $d$.

We need that neighborhood inside a family admitting a uniform height argument. Choose a large integer $a$ independent of $d$, and put $D=d-a$. Let $V$ be the space of degree-$a$ forms vanishing on $T$, with an integral basis over $\mathbb Q$ chosen to span the full lattice of integral forms in the space. Put $R_0=\dim V$. Use
$$
 G=\sum_{i=1}^{m_0} F_i L_i^D,\qquad F_i\in V,
$$
with $m_0$ fixed sufficiently large, at least $R_0+5n+2$. The $L_i$ are integral linear forms fixed before the $F_i$ vary.

Take $a\ge1+rM$. Each summand of $z_0 B$ is divisible by $x_j^D$, with degree-$a$ quotient in $V$. The terms $z_i y_i^{d-1}$ and the pure normal powers have the same property using their corresponding coordinate linear forms. Thus, enlarging $m_0$ once if needed, coordinate choices of the $L_i$ and integral $F_i$ give $G_0$. We may choose the $L_i$ arbitrarily close to those coordinates 3-adically and impose both of the following open conditions.

* Any $n+1$ of the forms are independent.
* For every forest of $2n-1$ edges on their indices there is no projective line on which the used forms are all nonzero as sections and proportional across edges.

Indeed, on a fixed line restriction to binary linear forms is onto. Starting at the roots of the forest, each other vertex costs one dimension for proportionality. The space of lines has dimension $2n-2$, less than the loss. Thus the finitely many bad incidences have proper closures. Integral points in any fixed congruence class are Zariski dense.

With the $L_i$ now fixed, a whole congruence class of the integral coefficients of the $F_i$ works for the local smoothness condition. Constants depending on the heights of the $L_i$ will be additive in the height estimates. In particular there is no requirement that their sizes be uniform in $D$.

## 4. Smoothness and rigidity

Choose $a$ above also large enough that $V$ generates the twisted ideal of $T$ and separates second jets at any collection of at most $2J$ distinct geometric points outside $T$, where $J=3(n+2)^2$. Indeed start with generators in one common degree. For each point multiply a generator nonzero there by a product of cubes of linear forms vanishing at each other point and nonzero there at the chosen point. The remaining degree at least two permits any two-jet. Multiplication by $L_i^D$ preserves this freedom at a point where $L_i$ does not vanish. For simultaneous jet separation one can use a different summand at each point, imposing zero jets at all other points in its coefficient form.

Let $\mathcal A=V^{m_0}$. Impose the dense open condition that any $R_0$ coefficient forms span $V$. Outside $T$, jet separation implies smoothness of general $H$ and of its common base. Along $T$ the normal coordinate forms give at least $n-s$ independent derivative directions for $G$, and at least $n-s-r-1$ on the common base. A singularity on $T$ for any $H_t$ requires at least $n-s-r$ derivative conditions, whereas the point and parameter together have dimension at most $s+r$. Our choice of $n$ excludes all these incidences for general coefficients. These arguments also give the expected dimensions, and the base is smooth of codimension $r+1$ in $H$.

To exclude an isomorphism of two smooth members, first note that the Picard group over an algebraically closed field is generated by the hyperplane class by Grothendieck–Lefschetz, since the member dimension is at least three. An isomorphism preserves its positive generator. The complete linear system is the original embedding by the hypersurface exact sequence, so an isomorphism extends to a projective linear isomorphism $g: \Lambda_t\to\Lambda_u$. The forms must agree after pullback up to a nonzero scalar.

Choose local linear lifts of these projective identifications on parameter charts. For a specified $t,u,g$ and scalar, excluding the identical map on the same space, choose $J$ points $P_i$ on $\Lambda_t$ with all $2J$ points $P_i,gP_i$ distinct and outside $T$. This is possible since $T$ has smaller dimension and the pointwise coincidence locus is proper. Equality of the forms imposes at least $J$ independent linear conditions by evaluation there. The choices of $t,u,g$ and scalar have dimension at most $2r+(n+1)^2+1<J$. Incidence dimension therefore excludes all such equivalences on one dense open of $\mathcal A$. The same proof with the whole space in place of both linear subspaces excludes nonidentity automorphisms of the smooth ambient hypersurface.

For a prescribed parameter line, its linear spaces form a hyperplane pencil in their union, which is a projective linear space. Its ambient section is smooth for general coefficients by the same derivative counts. Away from the base and $T$, each point determines a unique pencil member. A singularity on that member imposes its dimension as a linear space plus one independent conditions, by value and tangential derivatives. Degeneracy of the Hessian imposes one more. Two distinct singularities in one member cost twice the first count, with just one common parameter. Both bad cases have image of codimension at least one. At the base smoothness of the base prevents singularities. Thus the pencil has only isolated singular members with one ordinary double point each. It has singular members since the positive-degree discriminant of a smooth hypersurface of degree greater than one meets every line in the dual space over an algebraically closed field. Equivalently its Gauss map is finite onto a hypersurface since the pullback of the hyperplane class is ample. These arguments impose only finitely many extra open conditions.

## 5. Excluding all additional points of bounded degree

We give the number-theoretic details. For a minimal zero sum of $s'$ nonzero algebraic numbers $z_i$ in a number field $K$ of degree at most $b$, minimal meaning no proper nonempty zero subsum, one has
$$
 h([z_i])\le C(1+\delta_K+R_K(z)).
$$
Here $h$ is absolute logarithmic projective height, $\delta_K$ the normalized logarithmic absolute discriminant and $R_K$ the sum of $\log N\mathfrak p/[K: \mathbb Q]$ at finite primes where the valuations are not all equal. The constant depends on $b,s'$ only. For two terms this is immediate. For at least three apply the height input to the zero-sum hyperplane with coordinate boundary in projective space, over $\mathbb Q$ with degree bound $b$. This is a log general type pair since the $s'$ hyperplanes on $\mathbb P^{s'-2}$ are in general position.

Here is why the point avoids the geometric exception. Normalize one coordinate to one. On any positive-dimensional integral complex subvariety meeting the torus and contained in no proper subsum hyperplane, the logarithmic Gauss map is generically finite. Otherwise through a general point passes a curve with constant translated tangent plane $V'$ of the subvariety. On a smooth projective model of that curve take a zero or pole of some coordinate. Its nonzero integral vector of orders lies in $V'$ by taking residues of the linear combinations of logarithmic differentials annihilating $V'$. There are countably many such vectors and each containment is closed on the smooth torus locus. Over the uncountable field $\mathbb C$ one fixed vector must therefore be tangent generically. The associated diagonal derivation preserves the ideal. Applying its successive powers to the zero sum and using the Vandermonde matrix forces a zero subsum for each distinct weight, with at least two weights since the normalized coordinate has weight zero. This is impossible. On a log resolution the wedges of the logarithmic differentials give log canonical sections defining the Plücker map of these planes. Generic finiteness gives bigness as required.

The height input now gives the inequality over the field of the projective point. The truncated count agrees with the valuation test outside fixed bad primes. On extending to $K$ the loss of truncated count is at most the increase of normalized log discriminant, by the tower formula and the bound on each different exponent by the ramification index minus one from below.

For a point $P$ of degree at most $b$ put $K=\mathbb Q(P)$. Then $\delta_K\ll_{b,n}1+h(P)$. Indeed normalize a nonzero coordinate to one and use a bounded integral linear combination of the remaining coordinates separating the conjugates, avoiding at most $\binom b2$ hyperplanes. The generator has height at most $h(P)+O_{b,n}(1)$. Its primitive minimal polynomial has coefficients bounded by $2^b$ times the exponential of $b$ times this height. Multiplying the generator by the leading coefficient gives an integral generator with polynomial discriminant bounded exponentially in $1+h(P)$, as needed. The same coefficient count gives at most $O(\exp(cT_0))$ points of degree at most $b$ with $h(P)\le T_0$ for fixed $n,b$.

Vary the coefficients of the $F_i$ on the integral grid $1,\ldots,R$ in each coordinate. Suppose the spanning condition holds and $P\in H\setminus T$ has degree at most $b$. At most $R_0-1$ of the $F_i(P)$ and at most $n$ of the $L_i(P)$ vanish. Partition the nonzero $z_i=F_i(P)L_i(P)^D$ into minimal zero sums. Each block has truncated count bounded by
$$
 C_1(1+h(P)+\log R)+O_D(1).
$$
Indeed normalize one coordinate of $P$ to one. Except at primes of coordinate denominators all values are integral. Any unequal valuations in a block then require a positive valuation of a nonzero $F_i(P)$ or $L_i(P)$. The total contribution is bounded by summing their heights and the heights of coordinate denominators. We have $h(F_i(P))\le a h(P)+\log R+O(1)$ and $h(L_i(P))\le h(P)+O_D(1)$. The power $D$ does not affect the support. Here and below the coefficients of $h(P)$ and $\log R$ in the bounds are independent of $D$.

Join each block by a tree and retain $2n-1$ edges, possible by the choice of $m_0$ and the minimum block size two. Along every edge,
$$
 D h(L_i(P)/L_j(P))\le h(z_i/z_j)+h(F_j(P)/F_i(P))
 \ \le\ C_2(1+h(P)+\log R)+O_D(1).
$$
The rows $L_i-(L_i(P)/L_j(P))L_j$ have rank $n$. Otherwise a line through $P$ in their common kernel would contradict the forest condition. The maximal minors of $n$ independent rows therefore recover $P$, giving by the determinant height bound
$$
 (D-A) h(P)\le C_3\log R+O_D(1)
$$
for constants $A,C_3$ independent of $D,R$. Choose $D$ sufficiently large that $D>A$ and $cC_3/(D-A)<1$. A single set of $o(R)$ points now contains every possible extraneous point on this grid. Each point outside $T$ imposes a nontrivial linear condition on the coefficients and excludes at most $R^{\dim\mathcal A-1}$ grid vectors. The bad algebraic locus in §4 costs $O_D(R^{\dim\mathcal A-1})$ by the polynomial grid bound. These losses have density zero, whereas the congruence class in §3 has positive density for fixed $D$. A permitted choice exists for every sufficiently large $d$.

## 6. Specialization and local assertions

An inadmissible coincidence, meaning a singular parameter or a point outside $T$ over an admissible field, would specialize to one over a number field of degree at most $b$. Indeed spread the field out as an integral finite étale cover of degree at most $b$ over a nonempty open of an affine space over $\mathbb Q$. Spread the data over a nonempty open of that cover, retaining nonvanishing and membership conditions. Its image is open and contains a rational point, over which a closed point in the chosen open has degree at most $b$. The same argument applies to zeros of $Q$ or points on $Z$. This proves the claims over admissible fields. Adjunction and the large degree give ample canonical bundle, and smoothness in the indicated dimensions implies geometric integrality.

The included $Z$ supplies local points and a zero-cycle of degree one on the base. On every smooth member geometric weak Lefschetz gives trivial geometric étale fundamental group and, using degree-two cohomology with finite coefficients and the Kummer sequence, zero geometric Brauer group. Its geometric Picard group is generated by the rational hyperplane class. Hochschild–Serre then gives only constant Brauer classes. Finite étale torsors come from the ground field, so each can be twisted to admit a section. Every adelic point lifts along that section preserving orthogonality to the Brauer group by functoriality and reciprocity. This proves the theorem. $\square$
