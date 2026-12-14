# One named parameter on any formally real function field

**Research note.** This is a written proof proposal without a priority claim, formal verification or independent review. We use *Undecidable rational points on smooth hypersurfaces over real function fields* [T], Sections 2–4, together with Moret-Bailly [MB].

## Theorem

Let $F$ be a formally real finitely generated field extension of positive transcendence degree over a field $F_0$. There exists a single element $t\in F$, transcendental over $F_0$, such that the following holds.

For any computably enumerable set $A$ one can fix $N$ and, for every sufficiently large $d$, choose a single polynomial $G(u,t,X)\in\mathbb Z[u,t,X_0,\ldots,X_N]$ homogeneous of degree $d$ in $X$. The hypersurfaces $H_j$ defined by $G(j,t,X)$ are smooth and geometrically integral with ample canonical bundle. For every intermediate field $\mathbb Q(t)\subseteq L\subseteq F$ and every $j\in\mathbb N$, one has

$$
H_j(L)\ne\varnothing\iff H_j\text{ contains an } L\text{-line}\iff j\in A .
$$

Every $L$-point lies on an $L$-line. Each member has closed points of degrees two and three over each such $L$, independently of $j$. If $F$ is the function field of a curve over a real closed field $F_0$, each member also has lines over all completions at closed points of the smooth projective curve.

The element $t$ is fixed nonuniformly. The computation on input $j$ is substitution in an integer polynomial using that one named parameter. No uniform effective search for a good map is asserted.

## Proof

Choose a transcendence basis of $F/F_0$ and let $k$ be the relative algebraic closure in $F$ of the field obtained by adjoining all but one of its elements to $F_0$. Then $F=k(C)$ for a smooth projective geometrically integral curve $C/k$, by characteristic zero and regularity.

There exists a closed point $q$ of $C$ with formally real residue field. Indeed choose an ordering of $F$ and a real closure $R$ for this ordering. The relative algebraic closure $k'$ of $k$ in $R$ is real closed, as follows from the square-root and odd-polynomial criteria. Since the generic point gives a point of $C$ over $R$, quantifier elimination for real closed fields gives one over $k'$. Its coordinates lie in a finite extension of $k$ inside $k'$.

Use the elliptic curve $E:y^2=x^3+x+1$ from [T]. In [MB] choose the double cover $E\to\mathbb P^1$ with coordinate $1/x$, sending the origin to zero. Its branch locus consists of zero and the three reciprocals of roots of the cubic. For the marked set $\{q\}$ take an admissible function $f$ on $C$ as in [MB, Definition 1.5.2 and Proposition 2.3.1]. It has a simple zero at $q$. By [MB, Theorem 1.8(ii)] infinitely many nonzero integral $\lambda$ make $g=\lambda f$ good. We may also require $g$ étale above $1$, because only finitely many scalars are excluded by this last condition.

Set $t=1/g$. Then $t$ has a simple pole at $q$ and the map $t:C\to\mathbb P^1$ is étale over $1$. Goodness in characteristic zero gives equality of the groups of rational points over $k(t)$ and over $F$ on the twist
$$
E':(t^3+t+1)Y^2=X^3+X+1 .
$$
Indeed the twisting square class in [MB] is $g^4p(1/g)$ with $p(X)=X^3+X+1$, which is the class of $p(t)$. This is exactly the equality used in [MB, Equation (100)] after inversion of the parameter. In particular the integer representatives and the values of the morphism $z$ in [T, Section 3] at $F$-points have the same description as over $k(t)$.

The projective test (2) of [T] is sound over $F$. Formal reality again excludes all points at the unwanted boundary. At $q$ use an ordering of the residue field and order $F$ by the sign of the leading residue with respect to the uniformizer $1/t$, taken positive. The inequality $c^4\le1+t^2$ forces $c$ regular at $q$, while $c^2\ge tB^2$ forces $B$ to vanish there. This is the required zero residue at infinity for the rational functions from the integer representatives. Conversely every positive instance already has witnesses over $\mathbb Q(t)$ by [T]. Thus the projective schemes $Y_j$ there have no $F$-point on a negative instance and have a $\mathbb Q(t)$-point on every positive instance.

For the coprime degrees use the finite schemes
$$
w^2=t,\qquad X^3+X=\frac{1}{t-1}.
$$
The first has no $F$-point by the simple pole of $t$. At any point of $C$ over $1$ the right side of the second has a simple pole, whereas all poles of $X^3+X$ have order divisible by three. Thus these polynomials remain irreducible over $F$ and hence over each $L$. Over a real closed constant field the resulting union has a point in each completion of the rational function field. The quadratic splits at $1$. Elsewhere the cubic has regular right side and a simple residue root, since it has positive derivative at real roots and cannot have a triple root over an algebraically closed residue field. Hensel's lemma applies. In the curve case local points persist on pullback to each completion of $F$.

Take the disjoint union with $Y_j$, multiply by a projective line, and use the Segre embedding as in [T]. Apply the transfer theorem [T, Section 4] over $\mathbb Q(t)$ with constant extension $k$ and bound $[F:k(t)]$. This gives one equation for all constant parameters with the asserted smoothness and exact equality of points over $F$. An $L$-point therefore already lies on the prescribed closed subscheme by faithful flatness. Its ruling is defined over $L$. The coprime-degree closed points and local rulings are retained by containment. This proves the theorem.

## References

* [MB] L. Moret-Bailly, [Elliptic curves and Hilbert's tenth problem for algebraic function fields over real and p-adic fields](https://arxiv.org/abs/math/0409103), §§1.4–1.8, 2.3, 10.1.
* [T] *Undecidable rational points on smooth hypersurfaces over real function fields*, accompanying note, §§2–4.
