# Arithmetic in the complex field from one unary predicate of rational sections

**Research note.** This is a written proof proposal without a priority claim, formal verification or independent review.

## The theorem

There exists a single polynomial
$$
F(A,w,s,t,X)\in\mathbb Z[A,w,s,t,X]
$$
homogeneous in projective coordinates $X$, with the following properties. Fix **any transcendental complex number** $\alpha$. For each $w\in\mathbb C$ let $H_w$ be the hypersurface over $K=\mathbb C(s,t)$ defined by $F(\alpha,w,s,t,X)=0$. It is smooth and geometrically integral with ample canonical bundle and closed points of degrees two and three. In its closure over $\mathbb P^1\times\mathbb P^1$ there are lines over the henselized local rings of all nongeneric points of the base.

Add to the complex field the single unary predicate
$$
P(w)\quad\Longleftrightarrow\quad H_w(K)\ne\varnothing.
$$
Then the resulting structure interprets $(\mathbb N,0,1,+,\times)$ by **primitive positive formulas without parameters**. In particular its primitive positive theory is undecidable, and its first-order theory computes true arithmetic. The predicate is countable and contains **no algebraic number**. The language names neither the fixed transcendental number nor any additional complex constant. The geometric family uses $\alpha$ as a coefficient. We make no assertion here concerning the field $\mathbb C(t)$.

The issue is how to pass from two constants to one while keeping all witnesses projective. The graph of addition of affine coordinates acquires boundary points at simultaneous infinity. We choose a family of elliptic curves with a smooth fibre of complex multiplication at infinity and at zero. Separate tests of isogeny exclude both values even after taking projective closure.

## 1. A graph encoded by primes

Take the computable directed graph in *Arithmetic from a single decidable relation of rational sections* [G]. Its roles, two private cycles for each role, number vertices, equality vertices and operation vertices give a primitive positive interpretation of arithmetic. We use only the fact that the same interpretation works when each vertex is replaced by any nonempty set of copies, and arrows between copies depend only on the original vertices. Add a new marker vertex with arrows to and from every original vertex, with no loop at the marker. The interpretation will be applied to the original part after removing this marker.

Write $E:y^2=x^3+x+1$ and $j_0=6912/31$. For each prime $p$ let $J_p$ be the finite set of $j$-invariants of quotients of $E$ by a subgroup of order $p$. These sets are nonempty, algebraic, pairwise disjoint and avoid $j_0,0,1728$ by [P, Sections 2 and 5]. Fix one prime $p_*$ for the marker. Number the remaining primes computably and put them in bijection with the original vertices of the graph. This makes the graph with marker a computable binary relation on primes, denoted by $D(p,q)$.

## 2. Coordinates with two forbidden values

For a parameter $z$ on the affine line use
$$
D_z:\qquad Y^2=q_z(X)=X^3+zX+(z^6+1).
$$
In the chart $r=1/z$ use $X'=r^2X$, $Y'=r^3Y$ to give the equation
$$
(Y')^2=(X')^3+r^3X'+1+r^6.
$$
The fibres at zero and infinity are both $Y^2=X^3+1$, a smooth elliptic curve with complex multiplication. On the smooth locus the invariant is given by the nonconstant rational function
$$
J(z)=1728\frac{4z^3}{4z^3+27(z^6+1)^2}.
$$
This extends to a morphism of projective lines. The finite bad set $B$ will consist of the affine roots of
$$
b(z)=\big(4z^3+27(z^6+1)^2\big)(z^6+1)(1+z^2).
$$
Neither zero nor infinity is removed. The polynomial has rational coefficients. Discard also the finite affine fibre $J^{-1}(j_0)$ **only when using the graph interpretation**. For every prime $p$ there exist finite nonzero $z$ outside $B$ with $J(z)\in J_p$. Indeed the fibre of $J$ over any $j\ne0,1728,\infty$ is the zero set of
$$
27j(z^6+1)^2+4(j-1728)z^3.
$$
No root is zero, a zero of $z^6+1$ or a zero of the discriminant. The roots of $1+z^2$ already have $z^6+1=0$. Thus all these roots are admissible.

We describe explicitly the minor change in the tests of [P] needed over the chart at infinity. Use $\ell=1+z^2$ in the first chart and $\ell'=1+r^2$ in the second. On their overlap $\ell'=r^2\ell$. Parametrize the generic point $Q$ of the variable elliptic curve by $X=\ell t$, so $X'=\ell't$. Its ordinate is a square root of $q_z(\ell t)$, with the transformed ordinate given by multiplication by $r^3$. In the composition test use the coordinate $X/\ell=X'/\ell'$ for the second coefficient. It has simple zeros on every good fibre, including zero and infinity, since the constant terms of the cubics there are nonzero. Thus the same residue argument applies.

For precision, work over the parameter line over $\mathbb Q(s,t)$, deleting $B$ and the zero locus of $q_z(\ell t)$ in its indicated local frames. This last deletion removes no constant parameters outside $B$, because the cubic in $t$ has nonzero leading coefficient in each chart. The rank-four étale algebra in [P] is now formed with the two roots of the fixed $p(s)=s^3+s+1$ and the varying $q_z(\ell t)$, meaning one square root of each. The two twists, the quotient coordinates, the closed conic incidence and the descent of its projective witnesses agree on the overlap by the preceding coordinate changes. In particular at $z=\infty$ the domain of the reverse homomorphism still has a generic point, with first coordinate $t$ in the second chart.

## 3. Projective tests and their boundary

Use [P, Sections 1–3] to impose on a single parameter $z$ the condition that some positive prime $m$ be a composition $[m]=\psi\phi$ through $D_z$. Concretely the integer circuit encodes primality, and odd maps between $E$ and $D_z$ are tested by the conic condition of [P]. On every good constant fibre this is exact, by the proof there. In particular it fails at zero and infinity since $E$ does not have complex multiplication and the two indicated fibres do. Away from $J^{-1}(j_0)$ it is equivalent to $J(z)\in J_p$ for some prime $p$. At the isomorphic fibre the composition condition can be true for every prime. We need only that the parameter values there are algebraic.

Take a projective closure of this single-parameter test over $\mathbb P^1_{\mathbb Q(s,t)}$. More explicitly, on the good open the test is projective over an affine base, hence embeds into a fixed projective space over that open. Close it in the product of the projective parameter line with that projective space. Restriction to the original open recovers the original closed subscheme. In particular the exclusion of zero and infinity remains valid for $K$-points.

Use the same construction for two parameters $x,y$ and impose the prime relation $D(p,q)$ in place of separate primality. The arithmetic circuit now takes two integer arguments with two independent composition tests as in [G]. Close this incidence over the product of projective parameter lines. Retain **in addition** independent copies of the closed single-parameter tests for $x$ and for $y$, with separate witnesses. This prevents a degeneration of one test at a bad parameter from erasing the restriction on the other parameter.

Finally require each parameter to be the value of the usual quotient map $E\to\mathbb P^1$ on an auxiliary point of the constant elliptic curve. This is a closed projective incidence. Each $K$-point of $E$ is constant, since a rational map from a projective line to an elliptic curve over a characteristic-zero field is constant, applied successively to the two variables. Every complex value of the quotient map is attainable.

Consequently the resulting projective witnesses have the following properties over $K$.

1. Every possible pair $(x,y)$ consists of **finite nonzero algebraic numbers**. Indeed a good parameter lies in a prime fibre or the isomorphic fibre, and the additional bad values lie in the finite algebraic set $B$.
2. If both coordinates avoid $B$ and $J^{-1}(j_0)$, such witnesses exist precisely for pairs with $J(x)\in J_p$, $J(y)\in J_q$ and $D(p,q)$ true. The added single tests and the lifts to $E$ then have witnesses as well.

We need no description of the incidences when one parameter belongs to $B$.

## 4. One constant argument

Treat $A$ as an indeterminate transcendental over $\mathbb Q$. Over $\mathbb Q(A,s,t)$ add the affine parameter $w$ and impose the closed equation
$$
w X_1Y_1=X_0Y_1+A X_1Y_0
$$
on the preceding projective witnesses, where $x=[X_0:X_1]$ and $y=[Y_0:Y_1]$. On every possible $K$-point after $A\mapsto\alpha$, this is exactly $w=x+\alpha y$. Add two disjoint separate point families supported respectively at $w=A$ and $w=A^2$.

Embed this entire projective family over the affine $w$-line into a fixed projective space. Use the three additional quadrics and cubic point of [R] for base dimension two and multiply by the ruling line as in [P]. Apply the bounded-degree transfer [T, Section 4] over $\mathbb Q(A,s)(t)$ with constant parameter $w$, bound one and constant extension to $\mathbb C(s)$ by $A\mapsto\alpha$. Clearing fixed denominators gives the required polynomial with integer coefficients. Every transcendental $\alpha$ defines the required embedding. This proves the geometric assertions and gives exactly
$$
P=\{\alpha,\alpha^2\}\ \cup\{x+\alpha y:(x,y)\text{ has the witnesses of Section 3}\}.
$$
It is countable and has no algebraic elements, since $y$ is nonzero algebraic in every displayed pair.

## 5. Recovering the graph without parameters

First, $\alpha$ is uniquely defined by $P(a)\wedge P(a^2)$. For $a=x+\alpha y$ with $x,y$ nonzero algebraic its square has degree two as a polynomial in $\alpha$ and cannot equal $\alpha^2$ since $x\ne0$. The candidate $a=\alpha^2$ also fails. Thus we can use $\alpha$ by an existentially bound variable.

Choose an admissible marker $c_0$ with $J(c_0)\in J_{p_*}$ and let $h$ be its minimal polynomial over $\mathbb Q$, cleared to integral coefficients. Every root of $h$ is an admissible marker since $E$ and $J$ are defined over $\mathbb Q$ and isogeny degree is invariant under conjugation.

Use the following primitive positive condition on $x$.
$$
\exists c\quad h(c)=0,\quad P(x+\alpha c),\quad P(c+\alpha x),\quad
x\ne0,\quad b(x)\ne0,\quad J(x)\ne j_0.
$$
Commas denote conjunction. Clear the known nonzero denominator of $J$ and express each inequality $z\ne0$ by an inverse witness. We check carefully that this condition forces $x$ algebraic.

Both $x+\alpha c$ and $c+\alpha x$ are polynomials in $\alpha$ of degree at most two with algebraic coefficients. If the first equals $\alpha^2$, the second has degree three, impossible. Otherwise $x=a+\alpha b'$ for algebraic $a,b'$. If the second equals $\alpha^2$, comparison of its constant term forces $c=0$, impossible. Hence the second has degree at most one and $b'=0$. Thus $x$ is algebraic. Since $x,c$ are nonzero algebraic, neither displayed predicate can use a special singleton. The expression $x+\alpha c$ uniquely determines its ordered pair of algebraic coefficients, and similarly for the reverse order.

By Section 3 the condition picks out precisely all copies of original graph vertices. The marker has no loop and is excluded. For two domain elements, the formula $P(x+\alpha y)$ now tests exactly the desired arrow. Substituting these formulas into the primitive positive interpretation of [G] proves the assertion. All polynomials appearing in the interpretation have integral coefficients after clearing rational denominators. Neither the marker nor $\alpha$ is a named parameter.

## References

* [G] *Arithmetic from a single decidable relation of rational sections*, accompanying note, construction of the graph for arithmetic.
* [P] *Prime isogeny degrees as the exact section locus of a single hypersurface family*, accompanying note, §§1–4.
* [R] *Rational sections over every proper subvariety and undecidability over the whole base*, accompanying note.
* [T] *Undecidable rational points on smooth hypersurfaces over real function fields*, accompanying note, §4.
