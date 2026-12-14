# Prime isogeny degrees as the exact section locus of a single hypersurface family

**Research note.** This is a written proof proposal. It carries no priority claim and has not undergone independent review or formal verification.

## Theorem

Fix the elliptic curve $E:y^2=x^3+x+1$, with $j$-invariant $j_0=6912/31$. Let $A$ be **any computably enumerable set of rational primes**. Define
$$
U=\mathbb A^1_{\mathbb Q}\setminus\{0,1728,j_0\}.
$$
There is a single polynomial
$$
F(u,s,t,X_0,\ldots,X_N)\in\mathbb Z[u,s,t,X_0,\ldots,X_N]
$$
homogeneous of degree $d>N+1$ in $X$, with the following properties. Let $k$ be any algebraically closed field of characteristic zero, $K=k(s,t)$, and $u\in U(k)$ a constant. Write $H_u$ for the projective hypersurface defined by $F(u,s,t,X)=0$ over $K$.

1. The hypersurface is smooth and geometrically integral with ample canonical bundle. It has closed points of degrees two and three.
2. On taking its closure over $B=\mathbb P^1_k\times\mathbb P^1_k$, there is a relative line over the henselization of the local ring at every nongeneric point of $B$. In particular there are rational sections over every proper integral subvariety of the base.
3. The following equivalence describes the entire rational-point locus in the parameter.
$$
H_u(K)\ne\varnothing
\iff H_u\text{ contains a }K\text{-line}
\iff u=j(E/C)\text{ for some } C\subset E(k)\text{ of order } p\in A .
$$

For suitable $A$, point existence is therefore computably enumerable complete **with only one algebraic constant as input**, over $\overline{\mathbb Q}(s,t)$ or $\mathbb C(s,t)$. All degrees, including those in $s,t,u$, are fixed. The algebraic degree of the input constant is allowed to grow. This distinction matters when comparing with problems where the inputs must have rational coefficients.

The key step is a projective test for the composition of homomorphisms between two elliptic curves. It uses the conic method of Kim–Roush and Eisenträger [KR, E]. The bounded-degree transfer from [T] then puts every parameter into one smooth hypersurface family.

## 1. Testing composition without writing down an isogeny

Let $D$ be an elliptic curve with short Weierstrass equation $y^2=q(x)$, where $q(0)\ne0$, and put $p(x)=x^3+x+1$. Over $K$ consider the two twists
$$
p(s)Y^2=q(X),\qquad q(t)Y^2=p(X).
$$
A point of the first is an odd morphism $f:E\to D$, and a point of the second is an odd morphism $g:D\to E$. To see this for the first, pull back by $s=x$ on $E$ and multiply the ordinate by $y$. This gives an odd map over $k(t)$, extending by properness. A map of elliptic curves is a homomorphism plus a translation, and oddness forces the translating point to be two-torsion. Both descend to $k$. For instance specialize $t$ to a general constant after spreading the pointed homomorphism over an open of the parameter line. Its values on every constant torsion point are constant, since each torsion subgroup is finite étale and the open is connected. The specialized and generic maps thus agree on a dense set. The converse follows by descent through the quadratic extension. The same argument works for the second twist, interchanging the variables.

Write $f=\phi+T_1$, $g=\psi+T_2$, with $\phi,\psi$ homomorphisms and $T_i$ two-torsion. Adjoin square roots of $p(s)$ and $q(t)$ to get
$$
L=k(E\times D)=K(\sqrt{p(s)},\sqrt{q(t)}).
$$
This is a degree-four extension since the two polynomials have simple roots in separate variables. Write $P,Q$ for the generic points on the two factors. For an integer $m$ represented by $[m]P$, put
$$
U'=f(P)+Q,\qquad V=[m]P+g(Q).
$$
We claim that the conic condition
$$
x_E(V)Y^2+x_D(U')Z^2=W^2\qquad\text{over }L
\tag{1}
$$
is equivalent to $[m]=\psi\phi$. As a projective incidence, for the coefficient pairs $[a:b]$ and $[c:d]$ under the quotient maps $x_E,x_D$ we use $adY^2+bcZ^2=bdW^2$ with $[Y:Z:W]\in\mathbb P^2$. Thus the condition makes sense even at the origins.

Indeed $(P,Q)\mapsto(P,U')$ is an automorphism of $E\times D$. If $[m]=\psi\phi$ then
$$
V=\psi(U')+T_2-\psi(T_1).
$$
The two coefficients are defined over the one-variable function field $k(U')$, so (1) has a point by Tsen's theorem. If $V$ is identically the origin, the cleared equation has the point $[0:1:0]$.

Suppose instead that $[m]-\psi\phi$ is nonzero. Use the valuation at the graph $U'=T$ where $T$ is a point of $D$ with $x_D(T)=0$. The second coefficient has order one by $q(0)\ne0$. The first coefficient is a unit with residue
$$
x_E\big( ([m]-\psi\phi)(P)+\psi(T)+T_2-\psi(T_1)\big)\in k(E)^*.
$$
This is a nonsquare. The morphism inside the parentheses is a nonconstant isogeny followed by translation, hence étale in characteristic zero, and $x_E$ has two simple zeros. A solution of (1) scaled to integral coordinates with at least one unit would make this residue a square. In fact $Y$ and $W$ cannot both vanish in the residue field, since then the term of order one could not cancel. Reduction gives the contradiction. This proves the composition test.

## 2. Integer arithmetic and prime degrees

The nonintegral rational $j_0$ rules out complex multiplication, so $\operatorname{End}(E)=\mathbb Z$. In each of the twists of $E$ by $p(s)$ and $p(t)$, all rational points are multiples of the corresponding generic generator $G_a=(a,1)$ plus two-torsion. To present precisely the multiples, take the union of the graphs of $U_0\mapsto[2]U_0$ and $U_0\mapsto[2]U_0+G_a$, where $U_0$ is a variable on that twist. These give the even and odd integers, respectively. Addition is the graph of the group law. Using Section 1 with $D=E$ tests $m=nr$ by taking the multiples $[n]P$ and $[r]Q$ for $f(P)$ and $g(Q)$. Taking $n=1$ identifies integers in the two copies. This uses the extension given by $p(s),p(t)$, independently of the extension for any other composition test.

The Davis–Putnam–Robinson–Matiyasevich theorem [M] supplies an integer polynomial with integer witnesses defining $m\in A$ inside $\mathbb Z$. Here we regard $A$ as a subset of the integers and use the four-square representation of nonnegative integers if needed. The polynomial has a fixed finite arithmetic circuit. Applying the preceding tests to its gates therefore represents $m\in A$ by a fixed projective incidence.

For the variable curve take
$$
D_u:y^2=x^3+3v x+2v,\qquad v=\frac{u}{1728-u}.
$$
This has $j$-invariant $u$ by the short Weierstrass formula. On $U$ it is smooth with nonzero constant coefficient. Require in addition that $[m]=\psi\phi$ via Section 1 for $D=D_u$. The two odd-map twists allow every choice of homomorphisms. The possible compositions have a simple description.

If $D_u$ is not isogenous to $E$ only zero occurs. Otherwise $\operatorname{Hom}(E,D_u)$ is infinite cyclic, since composition with a fixed isogeny in the reverse direction embeds it in $\operatorname{End}(E)=\mathbb Z$. Let $\pi$ be a generator. Duality for elliptic curves is an additive isomorphism between the two Hom groups, so $\widehat\pi$ generates in the opposite direction. Their composites are precisely $[m]$ with
$$
m\in (\deg\pi)\mathbb Z,
$$
by $\widehat\pi\pi=[\deg\pi]$. Since $u\ne j_0$, the integer $\deg\pi$ exceeds one. Thus a prime $m$ occurs exactly when $m=\deg\pi$ is prime. A degree-$p$ isogeny from $E$ has cyclic kernel of order $p$ and realizes $D_u$ as a quotient. Conversely every order-$p$ quotient has generator of degree $p$ because any multiple $[a]\pi$ has degree $a^2\deg\pi$. This proves the exact prime-degree condition.

## 3. Uniform projective equations

We justify uniformity in $u$ since losing even finitely many specializations would change the asserted locus. Work over $U_{\mathbb Q(s,t)}$ localized further where $q_u(t)\ne0$, with $q_u$ the cubic of $D_u$. Every constant parameter in $U(k)$ lies in this open after extension to $K$, since $t$ is transcendental and the cubic is monic. All twists used above are now elliptic schemes. The quadratic-root algebras are finite étale of rank four. No isogeny between $E$ and $D_u$ needs to be chosen in the construction.

For each test take the closed homogeneous incidence in the product of the representative variables and the auxiliary projective plane over the corresponding étale algebra. Restrict scalars back to the base, pulling back along the diagonal for the representatives. This gives a projective incidence in the original variables with extra projective witnesses. Concretely, after the finite étale cover adjoining the two roots, impose the four conjugate conditions in four separate planes. Their product embeds by Segre, with permutation descent of the tensor product of the four hyperplane bundles. The points on the descended incidence are precisely the representatives and a projective solution over the root algebra. Products, graph conditions, and the finite unions used above preserve projectivity.

In particular one obtains projective schemes $Y_u$ with the desired point criterion, in one fixed projective embedding over the indicated parameter open. For clarity, this open is affine and a localization of a polynomial ring in one variable over $\mathbb Q(s,t)$. A projective bundle used for descent can be embedded into an ordinary projective space by choosing finitely many module generators. Its closed incidences have a finite list of homogeneous equations. Clearing their denominators gives equations over $\mathbb Q[u,s,t]$, since the only parameter factors inverted are units on this open. Every tested constant specialization therefore gives the required scheme. The arithmetic graph equations use fixed integers from the circuit and the group operations alone. In particular $m$ is a witness throughout.

## 4. Smooth transfer and local lines

Take the disjoint union of $Y_u$ with the fixed quadrics and the cubic point of [R] for the base $B$ of dimension two. Multiply by the ruling line and embed in disjoint coordinate spaces with Segre as there. Apply the uniform transfer of [T, Section 4] over $\mathbb Q(s)(t)$, with $u$ the constant parameter, degree bound one and constant extension to $k(s)$. This gives a single equation, and clearing fixed denominators gives $F$ in the stated polynomial ring. The fixed additional factors have no $K$-point and supply the two indicated closed points. The transfer gives the asserted equivalence for global points and lines.

The local proof of [R] is unchanged. At any nongeneric point of $B$, at least one of the three quadrics has unit coefficients and smooth isotropic reduction by Tsen–Lang. It therefore gives a line over the henselization in the product with the ruling. The fixed embedding factors through the hypersurface closure there by flatness of that product. These arguments apply at every constant parameter under consideration.

## 5. Effectivity

Let $A$ be the primes whose indices in the increasing sequence of primes belong to a fixed computably enumerable complete set. Given a prime $p$, compute any nonzero $p$-torsion point of $E$ over the algebraic numbers by division polynomials and take the quotient by its cyclic subgroup using Vélu's formulas [V]. This yields $u_p=j(E/C)$. No such quotient has $j_0$, since the degrees of nonzero endomorphisms of $E$ are squares. Neither $0$ nor $1728$ occurs, since the corresponding curves have complex multiplication and the rational endomorphism algebra is invariant under isogeny. The computation uses exact algebraic numbers, for instance minimal polynomials with isolating data. Section 2 shows that a given $u_p$ cannot also arise from any other prime degree. Thus $p\in A$ exactly when $H_{u_p}$ has a rational point.

Conversely, for algebraic $u$ enumerate degree bounds for polynomial tuples in $s,t$ and use algebraically closed field decision on the resulting finite coefficient systems, excluding the zero tuple. This enumerates precisely the soluble inputs. Since the polynomial $F$ is fixed it can be built into the algorithm. This proves computable enumerability and completeness.

## References

* [E] K. Eisenträger, [Hilbert's Tenth Problem for function fields of varieties over C](https://arxiv.org/abs/math/0609540), §§3–4.
* [KR] K. H. Kim and F. W. Roush, *Diophantine undecidability of $\mathbb C(t_1,t_2)$*, Journal of Algebra 150 (1992), 35–44.
* [M] Yu. Matiyasevich, *Hilbert's Tenth Problem*, MIT Press, 1993.
* [R] *Rational sections over every proper subvariety and undecidability over the whole base*, accompanying note.
* [S] J. H. Silverman, *The Arithmetic of Elliptic Curves*, second edition, Springer, 2009, Chapter III, and *Advanced Topics in the Arithmetic of Elliptic Curves*, Springer, 1994, Chapter II.
* [T] *Undecidable rational points on smooth hypersurfaces over real function fields*, accompanying note, Section 4.
* [V] J. Vélu, *Isogénies entre courbes elliptiques*, C. R. Acad. Sci. Paris Sér. A–B 273 (1971), A238–A241.
