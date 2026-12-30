# All enumerable positive tests on products of conics by projective varieties of index one

Let $p_i$ be the increasing primes above $257$ congruent to $11$ modulo $24$. Set
$$
   D_i: \quad X^2-2Y^2=p_i Z^2,\qquad
   k_J=\mathbb Q\left(\prod_{j\in J}D_j\right)
$$
for finite subsets $J$ of the positive integers, with $k_\varnothing=\mathbb Q$. Use the union over finite subsets for infinite $J$. These fields are regular over $\mathbb Q$. A positive test is the condition
$$
              \exists I\in\mathcal W\qquad I\subseteq J               \tag{1}
$$
for a computably enumerable collection $\mathcal W$ of finite subsets of unbounded allowed size.

**Theorem.** There are a fixed smooth projective geometrically integral curve $C/\mathbb Q$ with a rational point, a non-CM elliptic curve $E/\mathbb Q$, and a fixed cubic number field $P$ with the following property. Put $F=\mathbb Q(C)$. The predicates $V(k_J(C))\ne\varnothing$ obtained from smooth geometrically integral projective varieties $V/F$ are exactly the tests (1). Every test occurs in one fixed algebraic family with one integer parameter and all the following properties.

* The dimension is twelve. Whenever the points over $k_J(C)$ exist they are Zariski dense.
* The index is one, witnessed by fixed extensions of degrees three and eight. There are points over every completion of $F$ at a nontrivial absolute value and over every $\mathbb Q_v(C)$. Every closed fibre of a proper model over $C$ has a point over its residue field.
* Over $P(C)$ all these varieties are birational to $E^2\times\mathbb P^{10}$.

In particular there are infinitely many such varieties with no rational maps between distinct members in either direction even after adjoining projective factors, all becoming birational over a common cubic extension. One variety suffices to give a complete computably enumerable point test on the singleton sets. The test fields on singletons are regular surface fields with the same algebraic constants, mutually isomorphic over $\mathbb Q(\sqrt 2)$ after extension.

We use [Yangcheng Li, Sections over Constant Field Extensions and Local Solubility](https://hexagonmath.org/pdf/2612.12118v1) as a preprint input, including Lemmas 3.1 and 4.1 and Proposition 4.2, and combine the [conic product test](../ExactRankAndFieldTests/Tower39.md) with the [index-one modification](../ArithmeticRankAndLocalDimension/Sections38.md). The essential point is to use the new constant fields only for **necessity** and a final binary norm. The degree-three reduced norm in the sufficiency argument will always be solved over the original number-field function field.

## 1. One additional marked equation

For a finite set $I$ write $M_I=\prod_{i\in I}p_i$. The conic $X^2-2Y^2=M_I Z^2$ has a point over $k_J$ exactly when $I\subseteq J$. Indeed the classes $(2,p_i)$ are independent by their local invariants at the chosen inert primes. The kernel after adjoining the conic fields is their indicated span by successive applications of Amitsur's conic kernel theorem. This proves the statement for finite $J$ and the rest follows by descent to a finite stage. There is no point at infinity by regularity.

Use the construction of Li §§3–5 with two elliptic coordinates and prime three. Use ordinary integer Diophantine representation of the universal enumerable relation
$$
    (e,m)\qquad m=M_I\text{ for some finite set }I
                   \text{ listed by program }e.
$$
Include padding in $e$ as in Li §3.1. There are only affine and square rows by the polarization of integer multiplication. Put $e=s$ at a separate row for the parameter $s$. Use the common-vector arrangement of Li §3.3, with the spare map, and exactly one scalar-root row
$$
                              \xi=m .
$$
Here $m$ is one integer coordinate read by its own direction. There are no field-generator polynomials or sextic tests. As in Li's construction every individual row admits rational slopes when considered alone, with $\xi=1$ at the scalar-root row (assign the free reading the value one). Include the extra zero-direction mark.

Use Li's curve $C$, function $x$, marks $Q_j$, interpolation parameters $a_j=x(Q_j)$, elliptic maps and degree-three algebra $\Delta$ of invariants $1/3,-1/3$ at the two large primes $r_1,r_2$ of §4. Take $A$ a unit and noncube modulo both primes, and $\delta$ congruent to one there and of valuation one at a third prime. In Li (5.2) use
$$
                    h(\xi)=\frac{(\xi^4-\delta)^3}{(\xi^3-A)^4}.
$$
Keep the normalized equations of (5.1), interpolation, pole function $R$ and all other terms unchanged. Thus
$$
  H=h(\xi)\sum_j\lambda_j(x) H_j,\qquad
  f(H)=1+R H^{3N}+(r_1r_2)^{-1}H^{6N}.
$$
The poles of $R$ at the marks have order $a$ prime to three with $3N>a$. At the marks $h$ has no zero or pole on $\mathbb P^1(k_J)$ by regularity, irreducibility of both polynomials, and its value one at infinity.

Over $F$ take the open of $E^2\times\mathbb A^2$ with coordinates $(Z_1,Z_2,X,Y)$ where all denominators and $f(H)$ are nonzero, substituting
$$
                     \xi=X^2-2Y^2.
$$
Impose $\operatorname{Nrd}_\Delta(z)=f(H)$. The base open is nonempty for every rational $s$ by taking $(O,O,1,0)$ and inspecting any mark, where $H$ is regular so $f(H)$ has a pole or value one. After splitting $\Delta$ this is a product with $\mathrm{SL}_3$ by scaling one row. Thus it is smooth geometrically integral of dimension twelve and becomes birational to the indicated product since Gaussian elimination makes $\mathrm{SL}_3$ rational.

Take a projective closure over the parameter line retaining $Z_1,Z_2,\xi$, the projective conic coordinates $[X:Y:1]$ and projective norm coordinates $[z:1]$. Resolve preserving the smooth open and restrict to a nonempty parameter open by generic smoothness and geometric integrality of the generic fibre. This gives the required smooth projective family over $F$. Only finitely many integer codes are excluded. The two projective equations persist by closure wherever their coefficients are regular. The presence of the separate $\xi$-coordinate is important when the plane coordinates go to infinity.

## 2. Points on the compactification

The algebra $\Delta$ remains division over $k_J$, since every finite product used to form it has a point after the same quadratic extension $\mathbb Q(\sqrt2)$, over which the algebra remains division and the product becomes rational. At any rational mark it follows that the valuation of a nonzero norm over $k_J(C)$ is three times the minimum coordinate valuation by reduction. This also proves division there.

Consider a point over $k_J(C)$ at a surviving integer parameter. All the normalizing denominators are nonzero, by regularity over $\mathbb Q$ and the iterated anisotropic forms of Li (5.1). At each mark the scalar $H$ is regular and its vanishing is equivalent to the assigned conditions, by interpolation and the unit property of $h$. If $H$ is nonzero there, $f(H)$ has pole order $a$, otherwise it takes value one. Hence $f(H)$ is not identically zero. The norm equation now holds in projective coordinates and its homogenizing coordinate cannot vanish by division. Thus $H$ vanishes at each mark by the valuation constraint.

By Li Lemma 3.1, valid for extensions of arbitrary transcendence degree, the elliptic readings recover a common integer vector. At the scalar-root mark the residue of $\xi$ equals the corresponding positive integer $M_I$ for a listed $I$. The projective conic equation specializes there to a point of $X^2-2Y^2=M_I Z^2$ over $k_J$, by scaling coordinates to minimum order zero. This gives (1).

Conversely take a listed $I\subseteq J$ and use the integer witnesses in Li (3.3), with arbitrary spare integers. Write $M=M_I$. Choose
$$
          \xi=M\left(1+l\prod_j(x-a_j)\right)^2,\qquad l\in\mathbb Z .
$$
This lies in $F$, has value $M$ at each mark, and is a binary norm over $k_J(C)$ by the conic criterion. Before choosing its binary representation solve the reduced norm over **$F$**. Indeed the proof in Li §5.2 applies with this interpolant. At each marked disk over either $r_i$, elliptic formal group addition gives integral readings at the assigned mark and the other mark parameters are units. The new polynomial in $x$ is integral on the disk. The changed denominator is just a power of the same unit, the changed numerator is integral, and the other normalizations are units on primitive coordinates by residual anisotropy. Hence $H$ belongs to the marked parameter times the integral power series ring because the row is satisfied. This is the disk estimate of Li (4.3), so Proposition 4.2(ii) supplies the norm.

These choices give a dense set over the base. The spare elliptic coefficients give an independent infinite set in each copy of $E$. The displayed functions $\xi$ take infinitely many distinct values, and on each soluble affine conic the rational points are dense by projection from a point. Thus the plane points are dense as well. Over each such base point the soluble norm fibre has dense points, by translating the norm-one group and using the dominant map $w\mapsto w^3/\operatorname{Nrd}(w)$, whose derivative at one surjects onto the trace-zero space. Smoothness of the open projection gives the density assertion.

## 3. Index and local tests

The cubic field $P=\mathbb Q(\sqrt[3]{A})$ splits $\Delta$ by the local invariants. Over $\mathbb Q(\sqrt[8]{\delta})$ take $Z_i=O$, $X=\sqrt[8]{\delta}$ and $Y=0$. Then $h=0$ and the norm right side is one. The two field degrees are three and eight, the latter by Eisenstein, so the index is one.

Over every completion of $F$ nontrivial on the constants and over each $\mathbb Q_v(C)$ the same argument gives points. At the two nonsplit places an eighth root exists by Hensel's lemma since the primes are odd and $\delta$ is congruent to one. Elsewhere the split norm suffices. At a horizontal completion follow Li §5.4. If the residual algebra splits the algebra splits there. Otherwise $A$ has no residual cube root, by the local invariants at the two primes. At an unmarked point with $Z_i=O$ the residual $f(H)$ is nonzero as a rational function of $\xi$, since a geometric root of $\xi^4-\delta$ gives value one and the two polynomials are coprime. Choose a rational square $\xi$ avoiding the exceptional values. At a mark use the rational slopes solving the single row, realized by the elliptic formal group, and $\xi=1$. In either case the right side is a unit. Units are norms by the number-field reduced norm theorem on the residue field, since there is no real ramification, followed by Hensel lifting. Properness then gives the closed-fibre assertion.

## 4. Classification and two transfers

Any existential point test on this field system is enumerable on finite subsets by enumerating coordinates and testing identities in the explicit function fields. Existence is upward closed and every witness occurs at a finite stage. This gives the converse. Comparing the loci of two family members by inclusion or equality is $\Pi^0_2$-complete, already testing only singleton sets. The upper bound follows by comparing on the relevant finite sets. For hardness use programs listing singleton sets from a halting domain, with a program listing all singletons on the left. Both comparisons reduce totality to the stated test even if all $J$ are allowed. Padding avoids the fixed finite excluded parameters. Taking instead distinct single singleton lists gives the assertion on rational maps by density of points on a successful source field and emptiness on the target.

First, take a nonconstant $t\in F$ and apply Weil restriction to $\mathbb Q(t)$ as in Li Corollary 6.1. The point classification persists on $k_J(t)$ because $F\otimes_{\mathbb Q(t)} k_J(t)=k_J(C)$ by geometric integrality and finiteness. The index and local properties persist by the same argument as in that corollary and the two constant field extensions.

Second, one can require ample canonical bundle on both a smooth projective total space over $\mathbb Q$ and its smooth generic fibre over $\mathbb Q(t)$, retaining (1), index one, local points and points over the residue fields of every closed parameter. This last version drops the dimension, density and cubic splitting requirements. Apply [the complete intersection construction, §3](../ExactRankAndFieldTests/Arithmetic39.md) to a projective model of the Weil restriction as the prescribed scheme, with no extra components. Indeed every point of its auxiliary high-gonality curve over $k_J(t)$ lies over a rational point over $\mathbb Q$. It descends to a finite stage, and the source product of conics and a projective line becomes rational geometrically, so every rational map to that curve is constant. The constants of $k_J(t)$ are $\mathbb Q$. Thus exactly the same interpolation on the finite exceptional set forces these points of the complete intersection onto the prescribed scheme. The closed immersion preserves the two zero-cycles and the local witnesses. The complete intersection is dominant over the line because the prescribed model is, and properness supplies the closed-fibre points.
