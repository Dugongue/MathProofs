# Undecidable rational points on smooth hypersurfaces over real function fields

**Research note.** This is a written proof proposal. It carries no priority claim and has not undergone independent review or formal verification.

## 1. A single family

Let $A$ be any computably enumerable subset of the natural numbers. There are integers $N\ge5$ and $d_0$ such that, for every fixed $d\ge d_0$, one can choose a polynomial

$$
F(u,t,X_0,\ldots,X_N)\in\mathbb Z[u,t,X_0,\ldots,X_N]
$$

homogeneous of degree $d$ in $X$, with the following properties. For **every** formally real field $k$ and every natural number $j$, let $H_j$ be the projective hypersurface over $k(t)$ given by $F(j,t,X)=0$.

* It is smooth and geometrically integral with ample canonical bundle. It has closed points of degrees two and three, hence a zero-cycle of degree one.
* For every real closed $k$ it has points over all completions at closed points of $\mathbb P^1_k$.
* The following are equivalent for each positive integer $e$.

$$
j\in A
\iff H_j(k(t))\ne\varnothing
\iff H_j\text{ contains a }k(t)\text{-line}
\iff \exists\, f:\mathbb P^1_{k(t)}\to H_j,\quad \deg f^*\mathcal O(1)=e .
$$

Every rational point lies on a rational line. For a computably enumerable complete $A$, the parameter problem is therefore computably enumerable complete, simultaneously over $\mathbb Q(t)$ and $\mathbb R(t)$, with bounded degrees in $t$ and fixed ambient dimension. Over $\mathbb R(t)$ even the problem on general inputs with rational coefficients has a computably enumerable upper bound. For each candidate degree of a polynomial tuple in $t$, use real closed field decidability for its coefficient equations and the nonzero condition. Over $\mathbb Q(t)$ one simply enumerates tuples.

The two ingredients are a projective form of Denef's residue test and an adaptation of the forest of linear forms in *Stable maps of every degree and entire curves on a smooth hypersurface* [G]. We give the arguments needed here. The function field plays an essential role. The argument makes no assertion of undecidability over $\mathbb C(t)$ or of arithmetic confinement over number fields.

## 2. A projective test at infinity

Suppose $f\in\mathbb Q(t)$ is regular at infinity. Put $B=f/(1+f^2)$. Then $f(\infty)=0$ if and only if the equations

$$
c^2-tB^2=\sum_{i=1}^5 a_i^2,\qquad
1+t^2-c^4=\sum_{i=1}^5 b_i^2
\tag{1}
$$

have a solution in $k(t)$, for any formally real $k$. A positive instance already has a solution over $\mathbb Q(t)$.

Indeed, order $k$ and order $k(t)$ by the leading sign at positive infinity. If $c$ had a pole at infinity then $c^4$ would grow with exponent at least four, contradicting the second equation. If $f(\infty)\ne0$, then $B(\infty)\ne0$ and the first equation is impossible by leading signs.

Conversely $B$ extends continuously through real poles of $f$ by zero, and $|B|\le 1/2$. If $f(\infty)=0$, then $tB^2$ tends to zero in both directions. On $\mathbb P^1(\mathbb R)$ consider the continuous function $L=\sqrt{\max(0,tB^2)}$ extended by zero. Choose a constant $M>\max L$ and set $U=\min(M,(1+t^2)^{1/4})$, extended by $M$. We have $L<U$ everywhere since $L^4\le t^2/16$. Approximate their midpoint uniformly closely enough to get $L<c<U$ by a polynomial with rational coefficients in

$$
\frac{2t}{1+t^2},\qquad \frac{t^2-1}{1+t^2}.
$$

These coordinates identify the real projective line with the unit circle, so Stone–Weierstrass and approximation of finitely many real coefficients suffice. Both left sides of (1) are positive rational functions on the affine real line. Clearing by squared denominators and applying Pourchet's theorem [P] gives (1).

To express this test projectively, use a point $[a_0:\cdots:a_5]$ in projective five-space and a point with ordinary projective coordinates $[V:W:Z:b_1:\cdots:b_5]$ and impose just

$$
VZ=W^2,\qquad (1+t^2)Z^2-V^2=\sum_{i=1}^5 b_i^2,\qquad
(V-tB^2 Z)a_0^2=Z\sum_{i=1}^5 a_i^2 .
\tag{2}
$$

Formal reality forces $Z\ne0$ and then $a_0\ne0$. Normalize both to one, so $c=W$ and $V=c^2$. These ordinary projective equations are the ones used below.

## 3. A projective family representing the integers

Take $E:y^2=x^3+x+1$ with origin $O$. Its $j$-invariant $6912/31$ is a nonintegral rational number, hence $E$ has geometric endomorphism ring $\mathbb Z$ by the integrality of singular moduli. Put $p(t)=t^3+t+1$. Use the smooth projective twist

$$
E':p(t)Y^2=X^3+X+1
$$

over $\mathbb Q(t)$. We recall Denef's construction [D]. A point of $E'(k(t))$ corresponds to a morphism $E_k\to E_k$ commuting with negation. Indeed, pull back by $t=x$ and send $(X,Y)$ to $(X,yY)$. The resulting rational map extends by properness on the smooth curve. Equivariance gives the converse by descent through $k(E)/k(t)$. Each such map is $P\mapsto [n]P+T$ for $n\in\mathbb Z$ and $T\in E[2]{}(k)$, by the rigidity theorem for pointed maps of elliptic curves [S].

On $E'$ take the morphism $z:E'\to\mathbb P^1$ defined by the rational function obtained by evaluating $X/(2tY)$ at the double of the point. Rational functions on smooth complete curves define morphisms to the projective line. For each $k(t)$-point the resulting value is finite and belongs to $\mathbb Q(t)$. In fact doubling removes $T$. For $n=0$ the value is zero since $X/Y$ vanishes at $O$. Otherwise pullback gives

$$
z=\frac{(x/y)([2n]P)}{2(x/y)(P)} .
$$

This is invariant under $P\mapsto-P$, and $x/y$ is a uniformizer at $O$. Multiplication by $2n$ acts by $2n$ on the tangent space there, so $z$ is regular at infinity with value $n$. All integers occur over $\mathbb Q(t)$.

By the Davis–Putnam–Robinson–Matiyasevich theorem [M] choose an integral polynomial $P(u,z_1,\ldots,z_r)$ whose integer witnesses at $u=j$ represent $A$. On $r$ copies of $E'$ use the morphisms $z_i$ just described. Multihomogenize $P$ in the individual projective pairs for the $z_i$ to write its value as $f=G/H$, with $H$ a product of powers of their denominators. One can include the graphs of the morphisms as closed subschemes. In (2) clear $B^2$ by using

$$
B^2=\frac{G^2H^2}{(G^2+H^2)^2}.
$$

At a rational point over any of our fields $H\ne0$ and $G^2+H^2\ne0$. Thus the cleared equations create no rational witnesses at the boundary. The resulting projective family $Y_u$ over $\mathbb A^1_{\mathbb Q(t)}$ satisfies

$$
Y_j(k(t))\ne\varnothing\iff j\in A.
$$

Indeed $f$ has residue $P(j,n_1,\ldots,n_r)$ and belongs to $\mathbb Q(t)$, exactly the input to Section 2.

## 4. Confinement of all points of bounded degree

Here is the general transfer statement. Take any characteristic-zero field $K$ and any family $S_u\subset\mathbb P^q$ over affine parameter space over $K(t)$, defined by homogeneous equations with coefficients in $K[u,t]$. Allow a tuple of parameters. Fix $b\ge1$ and $N\ge5$ with $N>2q$. In every sufficiently large degree there is a single form $F\in K[u,t,X_0,\ldots,X_N]$ giving smooth hypersurfaces containing $S_u$ in the standard linear subspace. For **every** field extension $k/K$, every **constant** parameter $u\in k^{\dim(\text{parameter space})}$ and every extension $L/k(t)$ of degree at most $b$ one has

$$
H_u(L)=S_u(L).
\tag{3}
$$

The threshold is independent of the $t$-degrees of the coefficients for fixed numbers and $X$-degrees of the input forms. This also covers a single scheme by omitting the parameters. We prove this directly using the linear forms and Wronskian method of [G].

### The linear system

Choose $a\ge1$ at least the maximum input degree in $X$. Multiply the input equations by all monomials needed to reach degree $a$, and add each normal coordinate $X_{q+1},\ldots,X_N$ times each monomial of degree $a-1$. Repeat each generator $5N+2$ times to obtain $Q_1,\ldots,Q_m$ of $t$-degrees at most $h$. Their common zero scheme is $S_u$ on every fibre. Choose constant rational linear forms $\ell_i$ so that any $N+1$ are independent and no projective line supports a forest of $2N-1$ edges along which the incident restrictions are nonzero and pairwise proportional across each edge.

For existence, for a fixed line the restrictions vary freely as binary linear forms. Root each tree and count one condition per child for proportionality to its nonzero parent. Lines vary in dimension $2N-2$, so each such forest excludes a set whose closure is proper. Avoid these finitely many closures and the determinant loci. These choices can be found by enumeration and elimination over $\mathbb Q$.

For now let $D$ be a positive integer, and use indeterminates $c_i$ to form

$$
\sum_{i=1}^m c_i Q_i\ell_i^D .
$$

For each constant parameter this linear system over $k(t)$ has precisely the prescribed base locus, since at most $N$ linear factors vanish at a point. Bertini in characteristic zero gives smoothness off the base locus for general $c$. At each base point the normal derivatives span all $N-q$ normal directions, using a nonzero monomial and a surviving copy for each normal coordinate. The dimension of the base locus is at most $q<N-q$, so incidence excludes singularities on it as well. Thus the hypersurface discriminant $\Delta(u,t,c)$ is nonzero as a polynomial in $t,c$ at every constant parameter.

Choose an integer $J$ greater than its $t$-degree and every individual $c_i$-degree, with $J\ge2$. Put

$$
c_i=t^{J^i}(t^M-1)^i.
$$

To see that no constant parameter gives a singular hypersurface, first substitute $c_i=t^{J^i}R^i$ with $R$ independent. At $R=1$ the polynomial is nonzero by uniqueness of base-$J$ expansions of the exponents. Choose $M$ larger than the $t$-degree of the substituted discriminant in $t,R$ and also larger than $2mbh$ and $J^m+h$. The substitution $R=t^M-1$ preserves nonvanishing since powers of $t^M$ multiply coefficient polynomials of degrees below $M$, after the invertible translation of $R$. This works after every constant specialization.

### Bounds on a hypothetical extra point

Suppose a point outside $S_u$ exists as in (3). Enlarge the constant field to an algebraic closure $\Omega$ of $k$ and take a compositum in an algebraic closure of $k(t)$. Let $C$ be the smooth projective curve with function field $\Omega(t,P)$ generated by $t$ and the coordinate ratios of this point. Write $r=\deg(t:C\to\mathbb P^1)\le b$, $g=g(C)$, $e=\deg P^*\mathcal O(1)$ for the extended morphism $P:C\to\mathbb P^N$. Then

$$
g\le b e .
$$

Indeed a general constant linear combination $z$ of the ratios with one common nonzero denominator separates the $r$ embeddings over $\Omega(t)$ by separability. Its degree is at most $e$. For $r>1$ the map $(t,z)$ is birational onto a curve in $\mathbb P^1\times\mathbb P^1$ of arithmetic genus $(r-1)(\deg z-1)$ by adjunction. For $r=1$ the curve is rational.

Call a term surviving if $Q_i(P)\ell_i(P)\ne0$ generically. At least $4N+2$ terms survive. At each of the $M$ distinct roots of $t^M-1$, choose one point of $C$ above it. Some surviving $Q_i(P)$ or $\ell_i(P)$ must vanish there. Otherwise the orders of the surviving summands in a common local frame are distinct, equal to $i$ times the ramification index, which precludes cancellation. Homogenizing the $t$-coefficients to degree $h$ gives the bound

$$
M\le m((a+1)e+rh),\qquad M<2m(a+1)e .
\tag{4}
$$

In particular $e>0$. After homogenizing the coefficient polynomials of $c_i Q_i$ to the same $t$-degree $(m+1)M$, the sections $f_i=c_i Q_i(P)$ lie in a common bundle of degree

$$
T=ae+r(m+1)M\le C_0 e,\qquad C_0=a+2bm(m+1)(a+1).
$$

### Recovering the height from ratios

The surviving terms $f_i\ell_i(P)^D$ sum to zero. Each belongs to some minimal linearly dependent subset over $\Omega$ because it is in the span of the others. Join every pair in each such subset. The graph has no isolated vertices, so a spanning forest has at least $2N-1$ edges.

For a minimal dependence of size $s$, remove the fixed divisor common to its sections, leaving sections of a bundle of degree $B_0$ with no common zero. Each has at most $T+e$ distinct zeros, since taking a power does not increase the support. Any $s-1$ form a basis of the same span. Their Wronskian has degree

$$
(s-1)B_0+(s-1)(s-2)(g-1).
$$

Indeed in a local frame take derivatives of orders $0,\ldots,s-2$ in a parameter. The Leibniz and chain rules give the bundle power $s-1$ and the canonical power $(s-1)(s-2)/2$. It is nonzero since a basis adapted to vanishing orders has distinct orders and nonvanishing leading Vandermonde determinant in characteristic zero. At each point omit a section nonzero there, changing the determinant only by a nonzero scalar. Each other section of order $v$ contributes a factor of order at least $\max(0,v-s+2)$ to its column. Summing yields

$$
B_0\le s(s-2)(T+e)+(s-1)(s-2)\max(g-1,0).
$$

The quotient of two terms has degree at most $B_0$. The quotient of their coefficient sections has degree at most $T$. Thus along any forest edge

$$
D\deg(\ell_i(P)/\ell_j(P))
\le (m^2+1)T+m^2(e+g).
$$

The rows $\ell_i-(\ell_i(P)/\ell_j(P))\ell_j$ over the function field have rank $N$. Otherwise their kernel contains a projective line through $P$ violating the forest condition. Choose $N$ independent rows and write each ratio as a base-point-free pair of sections on $C$ of degree equal to the ratio degree. Clearing each row by its pair, the maximal minors recover $P$ and have degree at most the sum of those $N$ degrees after removal of common zeros. Therefore

$$
De\le N\big((m^2+1)C_0+m^2(1+b)\big)e .
$$

Choosing $D$ larger than the displayed coefficient is a contradiction. The choices of $J,M$ were made after $D$, and neither occurs in the coefficient. This proves (3) for every sufficiently large $d=a+D$. The construction is effective over $\mathbb Q$. Smoothness implies geometric integrality here since distinct positive-degree factors would meet in projective space and a repeated factor also forces singularities. Taking $d>N+1$ makes the canonical bundle ample by adjunction.

## 5. Local points and completion of the proof

Form the disjoint union of $Y_u$ with the two constant-in-$u$ finite schemes over $\mathbb Q(t)$ given by

$$
w^2=t,\qquad x^3+x=t^3+t^2+t .
$$

These remain fields of degrees two and three after any extension of the constant field in characteristic zero. The quadratic assertion follows from the order at zero. A rational root of the cubic would be a polynomial by integrality, necessarily $\alpha t+\beta$. Comparison gives $\alpha^3=1$ and $\beta=\alpha/3$, contradicting $\beta^3+\beta=0$.

For real closed $k$ the cubic has a root in every completion of $k(t)$ at a closed point of the projective line. At a finite real point it has a simple real root modulo the parameter because $3x^2+1$ is positive. At a nonreal point the residue field is algebraically closed and a cubic without a quadratic term and with linear coefficient one cannot have a triple root. At infinity set $s=1/t$ and $y=x/t$ to obtain $y^3+s^2 y=1+s+s^2$ with simple root one at $s=0$. Apply Hensel's lemma in each case.

Embed the disjoint union projectively using disjoint coordinate spaces. Multiply it by $\mathbb P^1$ and use the Segre embedding so the rulings are lines. This gives the family $S_u$ of Section 4. Take $K=\mathbb Q$ and $b=1$. Clearing fixed rational denominators gives the asserted integer polynomial. The two finite schemes give closed points of the stated degrees by fixing a rational point on the ruling factor. Subtracting the degree-two point from the degree-three point gives a degree-one zero-cycle. Local points persist by containment. Global points must lie on $S_j$ by (3), hence on the ruled part over $Y_j$. A rational line supplies morphisms of every positive degree by precomposing with $[v:w]\mapsto[v^e:w^e]$. Conversely such a morphism gives a rational point by evaluation. This proves all assertions.

In particular no computable function of the input length bounds the minimum degree in $t$ of polynomial coordinates for a point on the soluble members over $\mathbb R(t)$ for a complete $A$. Such a bound would give a finite decision procedure over the real closed field. The same holds over $\mathbb Q(t)$ for this family, since solubility over the two fields coincides and bounded rational witnesses would also be real witnesses.

## References

* [D] J. Denef, [The Diophantine problem for polynomial rings and fields of rational functions](https://doi.org/10.1090/S0002-9947-1978-0491583-7), *Transactions of the American Mathematical Society* 242 (1978), 391–399.
* [G] *Stable maps of every degree and entire curves on a smooth hypersurface*, manuscript, December 2026. The argument in Section 4 adapts its forest reconstruction, Wronskian estimate and use of coefficient zeros.
* [M] Yu. Matiyasevich, *Hilbert's Tenth Problem*, MIT Press, 1993.
* [P] Y. Pourchet, [Sur la représentation en somme de carrés des polynômes à une indéterminée sur un corps de nombres algébriques](https://doi.org/10.4064/aa-19-1-89-104), *Acta Arithmetica* 19 (1971), 89–104.
* [S] J. H. Silverman, *The Arithmetic of Elliptic Curves*, second edition, Springer, 2009, Chapter III, and *Advanced Topics in the Arithmetic of Elliptic Curves*, Springer, 1994, Chapter II.
