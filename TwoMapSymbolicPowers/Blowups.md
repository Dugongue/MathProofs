# Blowup rings and the symbolic associated graded ring

Write $S$ for the coefficient polynomial ring and $I$ for either [the block prime](Block.md) or [the flagged complex prime](Complexes.md). Set

```math
 E_I=\bigoplus_{d\in\mathbb Z} I^{(d)}u^d,\qquad
 R_I=\bigoplus_{d\ge0} I^{(d)}u^d,\qquad
 G_I=E_I/(u^{-1}),
```

with nonpositive symbolic powers equal to $S$.

**Consequences of the block degeneration.**

* The extended symbolic Rees algebra $E_I$ is a finitely generated factorial Gorenstein domain.
* The symbolic Rees algebra $R_I$ is normal and Cohen–Macaulay.
* Over a perfect field of positive characteristic both Rees algebras are strongly $F$-regular. Over a field of characteristic zero both have rational singularities.
* The symbolic associated graded ring $G_I$ is a Gorenstein domain. In positive characteristic over a perfect field it is Frobenius split. No claim of strong $F$-regularity of this last quotient is needed.

## A general transfer from symbolic initial ideals

First let $I$ be any nonzero homogeneous prime in a polynomial ring on $N$ variables whose initial ideal $J$ is squarefree and satisfies

```math
 \operatorname{in}(I^{(d)})=J^{(d)}\qquad(d\ge1).
```

Use a term order with this property. For a facet $F$ of the face complex of $J$ write $a(F^c)=\sum_{i\notin F} a_i$. A monomial $x^a u^d$ belongs to the extended initial algebra precisely for

```math
 a\in\mathbb N^N,\qquad d\in\mathbb Z,\qquad d\le a(F^c)\quad\text{for all facets}.
```

For the nonnegative version include $d\ge0$. To work literally in polynomial rings for the extended version, replace the monomial by $x^a v^{|a|-d}$. This embeds the algebra since $d\le|a|$ for every occurring monomial (use homogeneity and the initial formula). The embedding sends $u^{-1}$ to $v$. Use an order comparing $x$ first. The algebras are graded by polynomial degree and $u$-degree, so taking initial terms commutes with separating those pieces. This proves the displayed initial-algebra assertion also for sums of different orders.

Both semigroups consist of all lattice points of pointed rational polyhedral cones. They are finitely generated and normal. Lifting finite semigroup generators and subtracting leading terms gives finite algebra generation. By Hochster's theorem these normal semigroup rings are Cohen–Macaulay. Normality and the Cohen–Macaulay property lift, and the same normal semigroup degeneration gives rational singularities in characteristic zero and $F$-rationality over perfect fields in positive characteristic. We use [Bruns and Conca, Theorem 3.9, Corollary 3.10 and Remark 3.14](https://arxiv.org/pdf/math/0308102). Here the shear into the polynomial ring also supplies an ordinary positive grading.

For a prime in a polynomial ring, $G_I$ embeds in the associated graded of the regular local ring $S_I$, by definition of symbolic powers. The latter is polynomial over the residue field. Thus $u^{-1}$ is prime in $E_I$. Inverting it gives a Laurent polynomial ring, so Nagata's class group criterion gives factoriality. A normal factorial Cohen–Macaulay affine domain is Gorenstein since its canonical module is rank-one reflexive. The quotient by the nonzerodivisor $u^{-1}$ is Gorenstein as well. Over a perfect field of positive characteristic the Gorenstein $F$-rational ring $E_I$ is strongly $F$-regular by the Gorenstein criterion. The projection to nonnegative degrees is not in general an algebra retraction of a Laurent-graded ring. Instead take $E_I[z]$ with $z$ of degree $-1$. Its degree-zero part is $R_I$ by tagging $u^d$ with $z^d$. Projection to degree zero splits as a module map over this subring, so strong $F$-regularity descends.

## Compatibility with the exceptional divisor

Put $h=\operatorname{ht}I$ and work over a perfect field of characteristic $p$. The squarefree product of all $N$ variables belongs to $J^{(h)}$ since every minimal prime has height at least $h$. Lift it to a homogeneous polynomial $g\in I^{(h)}$ with that leading monomial and coefficient one. The polynomial-ring Frobenius trace applied after multiplication by $g^{p-1}$ gives a splitting $\phi$: the only possible contributing monomial at degree $N(p-1)$ has every exponent $p-1$, and it is the leading monomial. Here the trace takes the $p$th root of coefficients and selects exponents congruent to $p-1$ in each coordinate.

For $j\ge0$ this splitting sends $I^{(pj)}$ into $I^{(j)}$ and $I^{(pj+1)}$ into $I^{(j+1)}$. Indeed at $S_I$ the maximal ideal has $h$ parameters. Powers of orders $pj+h(p-1)$ and $pj+1+h(p-1)$ are contained respectively in the Frobenius powers of its $j$th and $(j+1)$st powers, by dividing each exponent by $p$ with remainder. Use the extra $h(p-1)$ from $g^{p-1}$ and Frobenius linearity, then contract. Thus on $G_I$ apply $\phi$ on degrees $pj$, sending them to degree $j$, and send all other degrees to zero. The second inclusion makes this well defined. Frobenius linearity and $\phi(1)=1$ give a splitting.

## Returning from the block prime to the flagged complex prime

Apply the preceding reasoning to $Q$ by [Block](Block.md). Localize at the corner determinant and change coordinates as in [Complexes](Complexes.md). We justify the descent separately, since specialization alone is not a general principle for singularities.

For $J'=(D)+P$ on that chart, expansion in the independent entries of $D$ gives

```math
 (J')^{(f)}=\sum_{i=0}^f (D)^i P^{(f-i)}
```

with extension in the independent $A$ coordinates and inversion of their determinant understood. Indeed tensor first with independent polynomial coordinates for $A$; symbolic powers extend since the symbolic graded of the extended filtration is the old graded domain with independent variables adjoined. More explicitly, that filtration has primary terms by the first nonzero graded class test and localizes to ordinary powers at the extended prime. Apply the same argument to the displayed filtration: its graded ring is $G_P$ with independent order-one symbols of the $D$ entries adjoined, by coefficientwise expansion, hence a domain. It agrees with ordinary powers after localization at $J'$, since denominators outside $P$ remain outside $J'$. This proves the formula.

In particular the localized extended algebra for $Q$ is

```math
 E_P[A,(\det A)^{-1},D_{ij}u].
```

The new variables $D_{ij}u$ are algebraically independent over the other factors and $D_{ij}=(D_{ij}u)u^{-1}$. Modulo $u^{-1}$ the same statement holds with $G_P$. Thus finite generation, the Cohen–Macaulay and Gorenstein properties descend by polynomial extension and localization or by the regular sequence setting the new variables to zero and $A$ to the identity. Factoriality of $E_P$ follows again from its prime element $u^{-1}$. Strong $F$-regularity and Frobenius splitting in the asserted cases descend by the algebra retraction evaluating the free variables. Rational singularities in characteristic zero descend through the smooth surjective product projection (equivalently pull back a resolution and use faithful flatness for its higher direct images).

Finally recover $R_P$ as the degree-zero ring of $E_P[z]$. In characteristic zero apply Boutot's rational singularities theorem for reductive quotients to this one-dimensional torus. In positive characteristic use the splitting above. Cohen–Macaulayness and normality over an arbitrary field follow by faithfully flat base extension to the algebraic closure: the explicit weighted generators give base change for every symbolic piece. This finishes the assertions.
