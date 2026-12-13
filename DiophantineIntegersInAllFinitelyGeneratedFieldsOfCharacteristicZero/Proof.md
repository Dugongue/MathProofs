# Diophantine integers in all finitely generated fields of characteristic zero

**Theorem.** Let $F$ be any finitely generated field of characteristic zero. There exist $m$ and $P\in\mathbb Z[T,W_1,\ldots,W_m]$ such that for every unital subring $R\subseteq F$,

$$
x\in\mathbb Z\quad\Longleftrightarrow\quad
\exists \mathbf w\in R^m\quad P(x,\mathbf w)=0 \qquad (x\in R).
$$

At integer inputs one can take integer witnesses. The polynomial may be chosen uniformly for all such $F$ with a fixed number field of constants and a fixed upper bound on the genus of a general complete intersection curve on some smooth projective model. In dimension one use the genus of the model itself.

**Separate conclusion.** The relative algebraic closure $K$ of $\mathbb Q$ in $F$ is Diophantine in $F$ with integer coefficients. This uses the rational predicate of Jaswal and Ryan, Lemma 2.10(b), without their Theorem A or its abc input. The integer conclusion additionally uses a Diophantine definition of $\mathbb Z$ in $K$.

## 1. A rational predicate for poles of odd order

Here and below existential tests are finite systems of polynomial equations, with finite disjunctions permitted. Over fields, invertibility is expressed by adjoining an inverse. We use the predicate $\Phi$ in [M. Jaswal and J. Ryan, *Hilbert's tenth problem over every number field*, §2.4, Lemma 2.10](https://hexagonmath.org/pdf/2612.01489v1). We state it explicitly because its use at geometric valuations is essential.

For $b\ne0$, choose $\epsilon$ from the union of $\{1,2,3,5,6,7,10,14\}$ and its multiple by $17$. Write $B=\epsilon b$ and $H=B(B-b^2)$. The test $\Phi(b)$ requires one such choice and $r,\omega$ with $BrH\omega\ne0$ making both

$$
B(B-r)(B+r),\qquad
B(B\omega^2-rH)(B\omega^2+rH)
$$

squares. Also allow $b=0$.

**Rational input.** For $0<b<1$ rational with square reduced denominator, $v_2(b)\ge4$ and $v_p(b)\ge2$ at $p=3,5,7,17$, the test has rational witnesses. This is precisely the part of Jaswal–Ryan Lemma 2.10(b) used below. Their proof refers to the simultaneous congruent-number twist result in [M. Jaswal, Theorem 1.2](https://doi.org/10.5281/zenodo.24135589).

**Geometric implication.** In any field of characteristic zero with a discrete valuation $v$ trivial on $\mathbb Q$, the test excludes negative odd $v(b)$. Indeed, if $v(b)$ is odd and negative then $v(B)=v(b)$ and $v(H)=3v(b)$. One of $r,rH$ has even valuation. In the first square take $X=B$, $L=r$. In the second multiply by $\omega^2$ and take $X=B\omega^2$, $L=rH$. For the choice with $v(L)$ even, $v(X)$ is odd. Then $X(X-L)(X+L)$ has valuation $v(X)+2\min(v(X),v(L))$, odd, which is impossible.

## 2. Forcing a constant on an arbitrary curve

Let $C$ be a smooth projective geometrically integral curve over a number field $K$, of genus at most $g$. We construct a test over $\mathbb Q$ depending only on $K,g$. Write $M=3570=2\cdot3\cdot5\cdot7\cdot17$.

**Choice of elliptic curves.** Use $4g+1$ twists

$$
E_i \colon\quad d_iY^2=X^3-X
$$

with distinct square classes $d_i$ in $K^\times/K^{\times 2}$, each with a rational point of infinite order. To see that this is possible, take $d=p^3-p$ for successive rational primes $p$ unramified in $K$ and avoiding the previously chosen $d_i$. At a place over $p$, the new $d$ has valuation one, so the classes are distinct. The points $(p,1)$ on the twists become $(p,\sqrt d)$ on $E:Y^2=X^3-X$. These have degree at most two, so only finitely many can be torsion by Northcott's theorem applied to the canonical height.

For at least one $i$, every $K(C)$-point of $E_i$ is constant. Otherwise choose a nonconstant map $C\to E_i$ for each $i$ (a rational map of smooth projective curves extends). Over $\overline K$, compose with $(X,Y)\mapsto(X,\sqrt{d_i}Y)$. The maps induce nonzero homomorphisms $J_C\to E$ by the universal property of the Jacobian. They transform by the distinct quadratic characters attached to $d_i$, hence are linearly independent over $\mathbb Q$ in

$$
\operatorname{Hom}_{\overline K}(J_C,E)\otimes\mathbb Q.
$$

Indeed, one can project any relation onto a single character by averaging over the finite multiquadratic Galois group. This vector space has dimension at most $4g$ by embedding into $\mathbb C$ and taking the induced maps on first rational homology, which determine the homomorphisms of complex tori. This proves the assertion.

Choose an even integer $\nu>4g+4$ and put

$$
D(s)=M\prod_{j=0}^{\nu-1}(s-j).
$$

Define $T(s)$ by requiring $D=D(s)\ne0$ and, for **each** $i$, an affine point $P_i$ on $E_i$ with $X(P_i)\ne0$. For each point impose

$$
y_i=\frac1{X(P_i)},\qquad u_i=\frac{D}{D+y_i^2},\qquad
b_i=\frac{2D}{(D+u_i^2)^2},\qquad \Phi(b_i).
$$

All displayed denominators must be nonzero. This is the single-entry version of the test in Jaswal–Ryan (2.1), with no auxiliary extension.

**Claim 1.** If $T(s)$ holds in $K(C)$, then $s\in K$.

Take the index $i$ for which every point is constant. At every geometric place of $C$, $y_i$ is a unit. If $D$ has a zero of odd order $a$, then $u_i$ has order $a$, $D+u_i^2$ has order $a$, and $b_i$ has order $-a$, contrary to §1. Each zero of $s-j$ is therefore of even order, since all other factors are units there.

If $s$ were nonconstant of degree $n$, each fiber over $0,\ldots,\nu-1$ would have at most $n/2$ geometric points and contribute at least $n/2$ to the ramification degree. Riemann–Hurwitz would give

$$
\nu n/2\le 2g(C)-2+2n\le 2g-2+2n,
$$

which contradicts the choice of $\nu$ for every $n\ge1$.

**Claim 2.** For every $a\in\mathbb Q$ there exists $s\in\mathbb Q$ such that $T(s)$ and $T(s+a)$ have rational witnesses.

Choose $s$ sufficiently large and positive and with $v_p(s)<\min(0,v_p(a))$ for every $p\mid M$, taking $v_p(0)=+\infty$. An integer plus $1/M^h$ works for large $h$ and large integer part. For either $z=s,s+a$, write $D=D(z)>2$. At $p\mid M$ we have $v_p(D)=1+\nu v_p(z)$, negative and odd.

For a fixed $i$ take a rational point of infinite order on $E_i$. A suitable nonzero multiple $P_i$ has $v_p(y_i)>v_p(D)$ at every prime with $v_p(D)>0$. Indeed the product of the finitely many groups $E_i(\mathbb Q_p)$ is compact, so nonzero multiples return arbitrarily near the origin, where $1/X$ vanishes. A nonzero multiple is affine and cannot have $X=0$, a point of order two. Real positivity makes the other denominators nonzero and gives $0<b_i\le2/D<1$.

At a prime with $v_p(D)>0$, $u_i$ is a unit, so $v_p(b_i)\ge0$. At $p\mid M$ put $A=v_p(D)$. Since $A$ is odd we have

$$
v_p(b_i)=v_p(2)+A-2\min(A,2v_p(u_i))
\ \ge\ v_p(2)-A\ \ge\ v_p(2)+\nu-1 .
$$

At any remaining prime, $v_p(D)$ is even, since away from $M$ any negative valuation equals $\nu v_p(z)$. Thus any pole of $b_i$ has even order. The rational input of §1 now applies. This proves Claim 2 without imposing primality conditions on the shifts.

## 3. Arbitrary transcendence degree and the constant field

The relative algebraic closure $K$ of $\mathbb Q$ in a finitely generated characteristic-zero field $F$ is a number field. Indeed any finite subextension of constants has degree bounded by the degree of $F$ over a purely transcendental subfield on a transcendence basis. If $F=K$, the assertion about constants is immediate. Otherwise take a smooth geometrically integral projective model $X/K$ using resolution of singularities and choose a projective embedding. For dimension one put $C=X$. In higher dimension let $g$ bound the genus of a general complete intersection curve cut by hyperplanes in the embedding.

Claim 1 still holds over $F$. Otherwise let a nonconstant $s$ and witnesses be given. On some nonempty open $U$ the entire finite tuple is regular and all asserted nonvanishings hold. A general complete intersection curve over $K$ is smooth and geometrically integral by Bertini, meets $U$, and has nonconstant restriction of $s$. For the last assertion take two distinct geometric values in the image of $s$ on $U$. The closure of each fiber has a component of codimension one. A general complete intersection curve meets each chosen component in $U$, by positivity of its degree and avoidance of the boundary of codimension at least two. The finitely many required nonempty open conditions on the hyperplanes can be met over $K$ because $K$ is infinite and its points are Zariski dense in the parameter space even over $\overline K$. Restricting to this curve contradicts Claim 1.

Define
$$
D_0(F)=\{a\in F : \ \exists s\in F,\ T(s)\land T(s+a)\}.
$$

We have proved $\mathbb Q\subseteq D_0(F)\subseteq K$, with rational witnesses at every rational input. If $h$ is the integer minimal polynomial up to scaling of a primitive element of $K$ and $d=[K : \mathbb Q]$, then $K$ is defined in $F$ by

$$
\exists u,c_0,\ldots,c_{d-1}\quad
h(u)=0,\qquad c_i\in D_0(F),\qquad
x=\sum_{i=0}^{d-1}c_i u^i .
$$

All roots in $F$ belong to $K$ and a chosen primitive element supplies the converse via rational coordinates. This proves the separate conclusion. An explicit way to combine all equations into one is given below.

## 4. Integer inputs and witnesses in every subring

For the integer result take a defining equation for $\mathbb Z$ in $K$ from [Jaswal and Ryan, Theorem A](https://hexagonmath.org/pdf/2612.01489v1), including the arithmetic inputs stated there. We give the entire passage to subrings, since witnesses from $K$ need not lie in a given subring.

In that defining equation replace each auxiliary variable by a linear combination of a fixed rational basis $b_1,\ldots,b_d$ of $K$ with new variable coefficients. Expand the polynomial coefficients in the same basis, clear integer denominators and equate every coordinate to zero. At any integer input the resulting system has rational witnesses by linear independence. Conversely, over $K$, a solution to the coordinate system gives a solution to the original equation by summing the coordinates against the basis. The converse uses only the polynomial identity.

When $F$ has positive transcendence degree, require the input and all new coordinates to lie in $D_0(F)$. This forces them to lie in $K$, and preserves rational witnesses at integer inputs by Claim 2. For $F=K$ omit these extra requirements. In either case we now have an existential test over $\mathbb Q$ defining $\mathbb Z$ in $F$ with rational witnesses at integer inputs.

For clarity, any finite disjunction of systems of equations can be expressed as a system by introducing selectors $e_i$ satisfying $e_i^2=e_i$, $\sum_i e_i=1$, and multiplying every equation of branch $i$ by $e_i$. All divisions and nonvanishing conditions are first written with inverse variables. Clear rational denominators. Pick distinct primes $p,q$ unramified in $K$ with $p\equiv1\bmod 8$ and $q\equiv1\bmod 8p$ by Dirichlet's theorem. None of $p,q,pq$ is a square in $F$, since a square root would lie in $K$ and the quadratic subfield would be ramified at $p$ or $q$. Thus simultaneous equations $A=B=0$ can be combined as $A^2-pB^2=0$. Iterating gives a single integer polynomial $G(x,\mathbf w)$ retaining rational witnesses.

The polynomial $\Gamma(t)=(t^2-p)(t^2-q)(t^2-pq)$ has no root in $F$ but a root modulo every positive integer. At an odd prime away from $pq$ one of the three units is a square modulo the prime, and a root lifts by Hensel's lemma. At $p$ use $q$, at $q$ use $p$ by quadratic reciprocity, and at $2$ use $p\equiv1\bmod 8$. The Chinese remainder theorem completes the claim.

For $e=\deg_{\mathbf w}G$, set
$$
P(x,\mathbf A,t)=\Gamma(t)^e G(x,\mathbf A/\Gamma(t)).
$$
At an integer input choose $t\in\mathbb Z$ making $\Gamma(t)$ divisible by a common denominator of a rational witness tuple. Taking $\mathbf A=\Gamma(t)\mathbf w$ gives integer witnesses. Any solution over a unital subring gives a solution of $G=0$ over $F$ by division, proving the theorem. Every choice in the construction can be made once for fixed $K,g$.

## 5. Consequences and scope

For every computably enumerable $S\subseteq\mathbb N$, take an equation representing membership over $\mathbb Z$ by the Davis–Putnam–Robinson–Matiyasevich theorem. Impose $P$ on each quantified variable and combine the equations as in §4. This gives a single many-one reduction valid over **all** unital subrings of $F$. In particular Hilbert's tenth problem with integer coefficients is undecidable in each. This is a consequence of actual definability of the integers. It makes no assumption that the subring has a computable presentation.

Uniformity over all models of arbitrary genus with the same number field $K$ would be false. Given a proposed fixed polynomial over $K$ with solutions at all integers, take an irreducible component with infinitely many input values in the Zariski closure over $K$ of the $K$-points of its solution variety. Its $K$-points are dense, so its function field has constant field $K$: any element algebraic over $K$ would specialize on a nonempty open to a root in $K$ of its irreducible polynomial. At the generic point the equation holds with transcendental input. Thus the dependence on the model in our uniformity statement is substantive.
