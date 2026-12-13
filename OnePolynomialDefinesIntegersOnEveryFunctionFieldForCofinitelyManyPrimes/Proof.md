# A single polynomial for all function fields over a number field, with one integer parameter

**Theorem.** For each number field $K$ there exists an integer polynomial
$P_K(N,T,\mathbf W)$ with the following property. For every finitely generated field $F/K$ with $K$ relatively algebraically closed in $F$, there is $N_0(F)$ such that for **every** integer $n\ge N_0(F)$ and **every** unital subring $R\subseteq F$,

$$
x\in\mathbb Z\quad\Longleftrightarrow\quad
\exists \mathbf w\in R^m\quad P_K(n,x,\mathbf w)=0
\qquad(x\in R).
$$

At integer inputs the witnesses can all be taken in $\mathbb Z$. Both the number of variables and the degree are independent of the dimension and geometry of the function field. Only the lower threshold depends on the field. The conclusion includes, in particular, all sufficiently large primes $n$.

There is also a separate assertion independent of a Diophantine definition of $\mathbb Z$ in $K$. A single existential test $D_0(n,x)$ over $\mathbb Q$, independent even of $K$, gives

$$
\mathbb Q\subseteq D_0(n,F)\subseteq K
$$

for every sufficiently large $n$ depending on $F$. This test uses the rational part of [M. Jaswal and J. Ryan, *Hilbert's tenth problem over every number field*, Lemma 2.10(b)](https://hexagonmath.org/pdf/2612.01489v1). The integer assertion additionally uses their Theorem A with the arithmetic inputs specified there.

## 1. A varying elliptic curve

For each positive integer $n$ let
$$
E_n \colon\quad Y^2=X^3-3X+n^2+2,\qquad
H_n(S)=n^2 S^4+9S^3-6S^2+S .
$$
The equation $Z^2=H_n(S)$ is birational to $E_n$ by $X=-2+1/S$ and $Y=Z/S^2$. The discriminant is nonzero and
$$
j(E_n)=\frac{-6912}{n^2(n^2+4)}.
$$
The rational point $(-2,n)$ has infinite order. Its double has finite nonintegral abscissa $4+81/(4n^2)$, and rational torsion points have integral coordinates by Nagell–Lutz.

**Lemma 1.** For a fixed smooth projective complex curve $C$, all sufficiently large $n$ admit no nonconstant morphism to $E_n$ from $C$ or from any connected unramified double cover of $C$.

**Proof.** There are only finitely many such double covers up to isomorphism, by finite generation of the topological fundamental group. Each of these curves, and $C$ itself, admits maps onto elliptic curves in only finitely many complex isogeny classes. Indeed a nonconstant map induces a nonzero homomorphism from its Jacobian to the elliptic curve, and a Jacobian is isogenous to a finite product of simple abelian varieties.

In each of those finitely many classes containing some $E_n$ choose one representative of that form. If two members of our family are complex isogenous they are already isogenous over $\overline{\mathbb Q}$. A finite kernel consists of algebraic torsion points, and the quotient is identified over $\overline{\mathbb Q}$ by its $j$-invariant. Potential good reduction is preserved under isogeny by the rational Tate module criterion, and is equivalent to integrality of $j$ at the given prime (Silverman, *The Arithmetic of Elliptic Curves*, VII.5.5). Consequently all $E_n$ in these classes have $j$ integral away from a fixed finite set of rational primes $S$ containing $2,3$. By the displayed formula both $n$ and $n^2+4$ then have all their prime factors in $S$. The equation
$$
-\frac{n^2}{4}+\frac{n^2+4}{4}=1
$$
is an $S$-unit equation over $\mathbb Q$, which has only finitely many solutions by the classical $S$-unit theorem. $\square$

## 2. The arithmetic predicate

Here and below existential tests are finite systems of polynomial equations, with finite disjunctions permitted. Over fields, invertibility is expressed by adjoining an inverse. We use the predicate $\Phi$ in [M. Jaswal and J. Ryan, *Hilbert's tenth problem over every number field*, §2.4, Lemma 2.10](https://hexagonmath.org/pdf/2612.01489v1). We state it explicitly because its use at geometric valuations is essential.

For $b\ne0$, choose $\epsilon$ from the union of $\{1,2,3,5,6,7,10,14\}$ and its multiple by $17$. Write $B=\epsilon b$ and $H=B(B-b^2)$. The test $\Phi(b)$ requires one such choice and $r,\omega$ with $BrH\omega\ne0$ making both

$$
B(B-r)(B+r),\qquad
B(B\omega^2-rH)(B\omega^2+rH)
$$

squares. Also allow $b=0$.

**Rational input.** For $0<b<1$ rational with square reduced denominator, $v_2(b)\ge4$ and $v_p(b)\ge2$ at $p=3,5,7,17$, the test has rational witnesses. This is precisely the part of Jaswal–Ryan Lemma 2.10(b) used below. Their proof refers to the simultaneous congruent-number twist result in [M. Jaswal, Theorem 1.2](https://doi.org/10.5281/zenodo.24135589).

**Geometric implication.** In any field of characteristic zero with a discrete valuation $v$ trivial on $\mathbb Q$, the test excludes negative odd $v(b)$. Indeed, if $v(b)$ is odd and negative then $v(B)=v(b)$ and $v(H)=3v(b)$. One of $r,rH$ has even valuation. In the first square take $X=B$, $L=r$. In the second multiply by $\omega^2$ and take $X=B\omega^2$, $L=rH$. For the choice with $v(L)$ even, $v(X)$ is odd. Then $X(X-L)(X+L)$ has valuation $v(X)+2\min(v(X),v(L))$, odd, which is impossible.

## 3. The test

Put $M=3570=2\cdot3\cdot5\cdot7\cdot17$. For $s$ in a field of characteristic zero let $T_n(s)$ require
$$
D=M H_n(s)\ne0,\qquad
P\in E_n\ \text{affine},\qquad
y=\frac1{X(P)},\qquad
u=\frac D{D+y^2},\qquad
b=\frac{2D}{(D+u^2)^2},\qquad \Phi(b).
$$

Quantify the point and auxiliary variables existentially, requiring all denominators nonzero. This adapts Jaswal–Ryan (2.1) to one entry. The elliptic curve supplying $y$ also occurs as the double cover cut out by $H_n$.

**Lemma 2.** For a curve $C$ as in Lemma 1 and all $n$ past its threshold, $T_n(s)$ in $\mathbb C(C)$ implies $s\in\mathbb C$.

**Proof.** The point $P$ gives a rational map to $E_n$ which extends to a morphism and hence is constant. Thus $y$ is a nonzero constant. At any zero of $D$ of odd order $a$, the function $u$ has order $a$ and $b$ has order $-a$, contrary to §2. Every pole of $D$ has order divisible by four because $H_n$ is quartic. Therefore the entire divisor of $H_n(s)$ is even.

If $H_n(s)$ is a square, choose a square root in $\mathbb C(C)$. Otherwise adjoining a square root gives a connected unramified double cover of $C$, by the local ramification criterion for quadratic extensions. In either case, a nonconstant $s$ and this square root would give a nonconstant map from one of the curves excluded in Lemma 1 to $E_n$. $\square$

**Lemma 3.** For every positive integer $n$ and every $a\in\mathbb Q$, there exists $s\in\mathbb Q$ such that $T_n(s)$ and $T_n(s+a)$ have rational witnesses.

**Proof.** Take $s=L+1/B^h$ where $B$ is the product of all primes dividing $Mn$ or the denominator of $a$. Choose $h$ so large that at every $p\mid B$ both $s$ and $s+a$ have valuation $-h$ and $4h-2v_p(n)\ge 4$. Also require $h>2v_p(n)$ there. Then choose the integer $L$ sufficiently large that for both $z=s,s+a$ we have $D=M H_n(z)>2$.

For $p\mid B$ the leading term of $H_n(z)$ strictly dominates all others $p$-adically. Hence
$$
v_p(D)=v_p(M)+2v_p(n)-4h .
$$
In particular this is negative and odd at $p\mid M$ and negative and even elsewhere in $B$. At primes outside $B$ it is nonnegative.

Choose a nonzero multiple $P$ of $(-2,n)$ with $v_p(1/X(P))>v_p(D)$ at each prime with $v_p(D)>0$. The product of the finitely many groups $E_n(\mathbb Q_p)$ is compact, so multiples return arbitrarily close to the identity, where $1/X$ vanishes. There are infinitely many choices since the point has infinite order, so we may avoid $X(P)=0$. The real inequalities give nonzero denominators and $0<b\le 2/D<1$.

At each prime with $v_p(D)>0$, $u$ is a unit and $v_p(b)\ge0$. For $p\mid M$ let $A=v_p(D)$. Since $A$ is odd,
$$
v_p(b)=v_p(2)+A-2\min(A,2v_p(u))\ \ge\ v_p(2)-A\ \ge\ v_p(2)+3.
$$
At every other prime with $v_p(D)\le0$, that valuation is even and hence so is $v_p(b)$. Thus $b$ has square reduced denominator and the rational input of §2 gives $\Phi(b)$ with rational witnesses. This works separately for both $z$. $\square$

## 4. One curve for all tests on a higher-dimensional model

Let $F/K$ be as in the theorem. The case $F=K$ already satisfies the upper inclusion in the separate assertion. Otherwise take a smooth projective geometrically integral model $X/K$ by resolution of singularities. Fix a complex embedding of $K$. Choose a smooth projective complex curve $C$ on $X_{\mathbb C}$ such that restriction of rational functions gives an embedding
$$
F\hookrightarrow \mathbb C(C)
$$
and every element of $F\setminus K$ restricts to a nonconstant function.

Here are details of the choice. In dimension one take $X_{\mathbb C}$ itself. In higher dimension take a very general complete intersection of hyperplanes in a projective embedding. By Bertini smoothness and geometric integrality hold on a nonempty open of the parameter space. For each rational function defined over $K$ require that the curve meet its domain of regularity and, for a nonzero function, avoid containment in its zero locus. For a nonconstant function also require that the curve meet two distinct geometric fibers in the domain of regularity. Each of these fibers has a component whose closure has codimension one. A general complete intersection curve meets that closure by positivity of the degree, and misses its boundary of codimension at least two. These requirements hold on a nonempty open for each function. There are only countably many functions in $F$ and $\mathbb C$ is uncountable, so one curve meets all requirements. This argument is why the threshold in Lemma 1 can be taken independently of the test witnesses and the input.

By Lemma 2, for all $n$ above that one threshold, $T_n(s)$ in $F$ forces $s\in K$. Thus
$$
D_0(n,F)=\{a\in F : \exists s,\ T_n(s)\land T_n(s+a)\}
$$
lies inside $K$ and contains $\mathbb Q$ with rational witnesses by Lemma 3. We can even define $K$ itself with a formula depending on $K$ alone and with the same varying parameter $n$. Take an integer polynomial $h$ proportional to the minimal polynomial of a primitive element of $K$. Quantify a root $u$ of $h$ in $F$ and express the input as $\sum_{i=0}^{[K : \mathbb Q]-1}a_i u^i$ with each $a_i\in D_0(n,F)$. Every such root belongs to $K$, and the rational coordinates of any element of $K$ give the converse.

## 5. Passing to all subrings

For the integer result take a defining equation for $\mathbb Z$ in $K$ from [Jaswal and Ryan, Theorem A](https://hexagonmath.org/pdf/2612.01489v1), including the arithmetic inputs stated there. We give the entire passage to subrings, since witnesses from $K$ need not lie in a given subring.

In that defining equation replace each auxiliary variable by a linear combination of a fixed rational basis $b_1,\ldots,b_d$ of $K$ with new variable coefficients. Expand the polynomial coefficients in the same basis, clear integer denominators and equate every coordinate to zero. At any integer input the resulting system has rational witnesses by linear independence. Conversely, over $K$, a solution to the coordinate system gives a solution to the original equation by summing the coordinates against the basis. The converse uses only the polynomial identity.

Require the input and all new coordinates to lie in $D_0(n,F)$. This forces them to lie in $K$, and preserves rational witnesses at integer inputs by Lemma 3. We now have an existential test over $\mathbb Q$ defining $\mathbb Z$ in $F$ with rational witnesses at integer inputs.

For clarity, any finite disjunction of systems of equations can be expressed as a system by introducing selectors $e_i$ satisfying $e_i^2=e_i$, $\sum_i e_i=1$, and multiplying every equation of branch $i$ by $e_i$. All divisions and nonvanishing conditions are first written with inverse variables. Clear rational denominators. Pick distinct primes $p,q$ unramified in $K$ with $p\equiv1\bmod 8$ and $q\equiv1\bmod 8p$ by Dirichlet's theorem. None of $p,q,pq$ is a square in $F$, since a square root would lie in $K$ and the quadratic subfield would be ramified at $p$ or $q$. Thus simultaneous equations $A=B=0$ can be combined as $A^2-pB^2=0$. Iterating gives a single integer polynomial $G(N,x,\mathbf w)$ retaining rational witnesses.

The polynomial $\Gamma(t)=(t^2-p)(t^2-q)(t^2-pq)$ has no root in $F$ but a root modulo every positive integer. At an odd prime away from $pq$ one of the three units is a square modulo the prime, and a root lifts by Hensel's lemma. At $p$ use $q$, at $q$ use $p$ by quadratic reciprocity, and at $2$ use $p\equiv1\bmod 8$. The Chinese remainder theorem completes the claim.

For $e=\deg_{\mathbf w}G$, set
$$
P_K(N,x,\mathbf A,t)=\Gamma(t)^e G(N,x,\mathbf A/\Gamma(t)).
$$
At an integer input choose $t\in\mathbb Z$ making $\Gamma(t)$ divisible by a common denominator of a rational witness tuple. Taking $\mathbf A=\Gamma(t)\mathbf w$ gives integer witnesses. Any solution over a unital subring gives a solution of $G=0$ over $F$ by division. All formulas here treat $n$ as the value of a single variable $N$. No change in syntax is needed as $n$ varies. This proves the theorem.


## 6. A sufficient test for an individual parameter

The preceding global proof gives eventual validity. There is also a local way to certify a particular parameter. Assume $X$ has positive dimension and fix **one** smooth geometrically integral complete intersection curve $C_0$ over $K$ in the chosen hyperplanes, taking $C_0=X$ in dimension one. Such a choice exists by Bertini and infinitude of $K$. Exclude finitely many primes so that the embedded model, these hyperplanes, and their smooth proper geometrically integral curve have good reduction. This is possible by spreading out. At a remaining place above a rational prime $\ell>3$, any positive integer $n$ divisible by $\ell$ works.

Indeed, if a nonconstant $s$ with witnesses existed, choose a curve section as in §4 for this one tuple, now over $K$, with hyperplanes sufficiently close at the chosen place to those giving $C_0$. Such choices preserve the smooth complete intersection reduction, and a nonempty local open of hyperplane tuples contains a Zariski dense set of $K$-tuples. The nonconstant restriction and the finitely many witness conditions are nonempty Zariski open conditions as in §4. The resulting curve $C$ has good reduction at the chosen place.

Every geometrically connected unramified double cover of this curve acquires good reduction after a finite extension of the local field. To see this, first extend the field to define the cover. Write it by adjoining the square root of a rational function $f$ with even divisor on the generic curve. On the smooth proper model there is one irreducible special fiber. Multiply $f$ by a power of a uniformizer to make its order there even. This twist becomes trivial after a further quadratic extension. The divisor of the modified $f$ is now even on the entire model, which is regular. Locally the function is therefore a square times a unit, by using local equations for the half-divisor. The normalization gives a finite étale double cover because $2$ is invertible. This supplies the required smooth proper model after base change.

Thus neither the curve nor such a cover can map nontrivially to $E_n$ over the algebraic closure. A nonconstant map would give an elliptic quotient of a Jacobian with potentially good reduction, hence a potentially good elliptic curve by the rational Tate module criterion. But $\ell\mid n$ and $\ell>3$ force negative valuation of $j(E_n)$. The argument of Lemma 2 applies to this curve and contradicts nonconstancy. This proves the test, in particular allowing the choice $n=\ell$ at any such place.

## 7. Consequences and limitation


Take an integer equation representing a computably enumerable set of natural numbers over $\mathbb Z$ by the Davis–Putnam–Robinson–Matiyasevich theorem and impose $P_K$ on its witnesses. Combine the equations as in §5. This gives a fixed degree and a fixed number of unknowns depending only on $K$ and the set being represented. For each $F$ and all sufficiently large $n$, this one equation with parameter $n$ represents membership simultaneously over all unital subrings of $F$. Taking a complete computably enumerable set gives undecidability with both bounds fixed. We claim no algorithm here to find the threshold from a field presentation.

A fixed parameter value cannot work for every $F$. Indeed if one equation worked uniformly, take an irreducible component with infinitely many input values in the Zariski closure over $K$ of its $K$-solutions. This component has dense $K$-points, so its function field has constant field $K$. An algebraic element of that function field would specialize on a nonempty open to a root in $K$ of its irreducible polynomial. But the equation holds at the generic point with transcendental input. Thus the order of quantifiers in the theorem matters.
