# An exact criterion with mixed characteristic and nilpotents

All rings are commutative with identity and subrings contain that identity. Put $A_\mathbb Q=A\otimes_\mathbb Z\mathbb Q$. Connected means that the spectrum is connected, equivalently that the only idempotents are zero and one.

**Theorem.** For a finitely generated $\mathbb Z$-algebra $A$ of characteristic zero, the following conditions are equivalent.

1. One polynomial with integer coefficients defines $\mathbb Z$ existentially in every subring of $A$, including $A$ itself.
2. A finite system of integer polynomial equations defines $\mathbb Z$ in $A$ with integer witnesses at every integer input.
3. Both $A$ and $A_\mathbb Q$ are connected, and $A_\mathbb Q$ is reduced.

The necessity is elementary. Sufficiency uses the arithmetic inputs stated in the appendix. The quantifier over subrings in 1 matters. It ensures integer witnesses by taking the subring $\mathbb Z$. In particular 1 implies 2. We allow nilpotents supported in positive characteristic and components of different characteristics.

## 1. Obstructions to integer witnesses

Suppose 2 holds. If $e$ is a nontrivial idempotent of $A$, splice integer solutions for zero and one by using the first on $1-e$ and the second on $e$. This makes $e$ an accepted input, impossible since it is not an integer.

If $A_\mathbb Q$ has a nontrivial idempotent, write it as $a/N$ with $a\in A$ and $N>0$. The element $a^2-Na$ is killed by some positive integer $h$. Replacing $a,N$ by $ha,hN$ gives $a^2=Na$ already in $A$. Take integer solution tuples including their inputs, one at each integer. Two tuples $v,w$ with different inputs agree coordinatewise modulo $N$. Write $w=v+Nd$. Then $v+ad$ is a solution. Indeed for every defining polynomial $f$ write $f(v+Td)=Tg(T)$ in $\mathbb Z[T]$. We have $g(N)=0$ and $ag(a)=ag(N)=0$. Its input in $A_\mathbb Q$ has two different rational coordinates along the idempotent, a contradiction.

If $A_\mathbb Q$ is nonreduced, take a nonzero square-zero element there, clear denominators and multiply by an integer killing the square of its lift. We obtain $\epsilon\in A$ of infinite additive order with $\epsilon^2=0$. Take the reduced Zariski closure over $\mathbb Q$ of the chosen integer solutions. One irreducible component dominates the input line. Its smooth open where the input has surjective differential is nonempty by generic smoothness. Outside the other components it contains a chosen integer solution by density. At that point a rational tangent vector has nonzero input coordinate. Clear denominators to obtain an integral vector $d$. Adding $\epsilon d$ to the tuple preserves every equation by the first-order Taylor formula. Its input differs from an integer by a nonzero square-zero element, again impossible.

## 2. Combining equations over a ring with nilpotents

**Lemma.** For any connected $A$ as above there is an integer polynomial $H(U,V)$ with $H(0,0)=0$ such that in $A$,
$$
H(u,v)=0\quad\Longrightarrow\quad u=0,\quad v\in\sqrt{(0)}.
$$
The same polynomial has only the zero pair as a zero modulo the nilradical in $A/\sqrt{(0)}$.

**Proof.** Consider the finitely many fraction fields $F_i$ of the minimal components. Their constant fields $k_i$ (relative algebraic closures of their prime fields) are number fields or finite fields. At least one has characteristic zero, since otherwise a product of primes would be nilpotent in $A$.

There is a bound $G$ such that a smooth projective geometrically integral curve over any $k_i$ of genus greater than $G$ has only constant $F_i$-points. Indeed, a nonconstant point would give a dominant rational map from a fixed projective model of $F_i$ to the curve. After extending constants to an algebraic closure, normalize a general complete intersection curve on the model. It still dominates the target. To see this, take two distinct values attained in the domain of definition and intersect their fiber closures by general hyperplanes. Each has a divisorial component and the sections meet it away from its boundary by dimension and degree.

Bertini irreducibility gives an integral curve, and its normalization has genus bounded by the fixed arithmetic genus of the general linear section. For dimension one use the normalization of the model itself, and dimension zero requires no test. A nonconstant map of smooth projective curves cannot increase genus from source to target, by Riemann–Hurwitz after factoring off a power of relative Frobenius in positive characteristic. This proves the bound.

Take an odd prime $q$ larger than a nilpotence exponent of the nilradical of $A$ and different from the positive component characteristics and a rational prime $a$ avoiding them and unramified in all the number fields $k_i$. Choose $D\ge3$ divisible by all positive component characteristics, prime to $q$, with $(D-1)(q-1)/2>\max(G,1)$. Require $D$ also to exceed a nilpotence exponent of the nilradical of $A$, which exists by Noetherianity. Consider the smooth projective models of

$$
Y^q=U+aU^D.
$$

The right side is squarefree over every $k_i$. Its derivative is one in the positive characteristics, and in characteristic zero it has nonzero derivative at every root. Each simple root and infinity is totally ramified in the degree $q$ cover, with no other ramification. Thus the curves are geometrically integral of genus $(D-1)(q-1)/2$ by tame Riemann–Hurwitz.

Over the number fields there are only finitely many points by Faltings. Choose a rational prime $b$ avoiding the positive characteristics, unramified in the number fields and avoiding every prime below the zeros and poles of all nonzero affine $Y$-values in this finite list. Put

$$
H(U,V)=U+aU^D-(bV^q)^q.
$$

Over the characteristic-zero $F_i$, a zero would give a constant point on the curve. No nonzero $Y$ in the list has the form $bV^q$, since $V$ would be constant and valuations above $b$ would give $0\equiv1\bmod q$. Also $U+aU^D=0$ forces $U=0$ by valuations above $a$. Over every positive-characteristic $F_i$, both entries of a zero are constants by the same genus bound and algebraicity of $V$ over the constants.

The irreducible components of the spectrum form a connected intersection graph. At an intersection the two values of an entry agree in the residue field. A nonzero constant on a positive-characteristic component is a unit there, since it belongs to a finite field and its inverse is a power of itself. Starting from a characteristic-zero component and propagating across intersections forces both entries to vanish on every component. This proves the reduced assertion. In $A$ both entries are therefore nilpotent, and the large powers vanish, leaving $u=0$. This proves the lemma.

## 3. Sufficiency

Assume 3. Let $T$ be the ideal of integer torsion in $A$. It is finitely generated, so $NT=0$ for some positive integer $N$. The map into the product of the characteristic-zero component fields has kernel $T$, since $A_\mathbb Q$ is reduced. In particular every nilpotent belongs to $T$.

For each characteristic-zero component field $F_i$ let $P_i$ be the polynomial in the appendix, with its own witness variables. Choose $s$ with $2^s\ge N$. Introduce variables $w,e_0,\ldots,e_{s-1}$. Put

$$
J(t)=\sum_{l=q}^{2q-1}\binom{2q-1}{l}t^l(1-t)^{2q-1-l}.
$$

Form the list of constraints

$$
L=x-Nw-\sum_{j=0}^{s-1}2^j J(e_j),\qquad
e_j^2-e_j,\qquad P_i(w,\mathbf y_i).
$$

Starting at $L$, successively replace the accumulator $U$ by $H(U,V)$ for each remaining constraint $V$, and equate the final polynomial to zero. The lemma applied backwards gives $L=0$ exactly and every other equation modulo the nilradical.

Each $e_j$ reduces to zero or one since the reduced spectrum is connected. Write this value as $d_j$. Then $J(e_j)=d_j$ exactly because $J(t)$ is divisible by $t^q$ and $1-J(t)$ by $(1-t)^q$ by the binomial theorem. On each characteristic-zero component the image of $w$ is an integer by the corresponding $P_i$. At an intersection in $\operatorname{Spec} A_\mathbb Q$ these integers agree, since the residue field has characteristic zero. By connectedness of that spectrum they all equal a single integer $m$. Thus $w-m\in T$, giving $Nw=Nm$. Now $L=0$ yields $x\in\mathbb Z$.

Conversely at any integer $x$, take $w$ to be the Euclidean quotient by $N$, the bits to be the digits of the remainder, and the witnesses for each $P_i$ to be integers. Every constraint vanishes. These witnesses work in every subring, proving 1.

For instance, $\mathbb Z[t]/(pt,t^2)$ passes both connectedness tests and its rationalization is a field. In contrast $\mathbb Z[t]/(t(t-p))$ is connected but splits rationally, $\mathbb Z\times\mathbb F_p$ already splits integrally, and $\mathbb Z[t]/(t^2)$ retains a nilpotent rationally. Here $p$ is any prime.

## Appendix. The field input

The following argument extends the arithmetic predicate of Jaswal and Ryan. It is reproduced to make the dependence on the number-field inputs explicit.

**Theorem.** Let $F$ be any finitely generated field of characteristic zero. There exist $m$ and $P\in\mathbb Z[T,W_1,\ldots,W_m]$ such that for every unital subring $R\subseteq F$,

$$
x\in\mathbb Z\quad\Longleftrightarrow\quad
\exists \mathbf w\in R^m\quad P(x,\mathbf w)=0 \qquad (x\in R).
$$

At integer inputs one can take integer witnesses. The polynomial may be chosen uniformly for all such $F$ with a fixed number field of constants and a fixed upper bound on the genus of a general complete intersection curve on some smooth projective model. In dimension one use the genus of the model itself.

**Separate conclusion.** The relative algebraic closure $K$ of $\mathbb Q$ in $F$ is Diophantine in $F$ with integer coefficients. This uses the rational predicate of Jaswal and Ryan, Lemma 2.10(b), without their Theorem A or its abc input. The integer conclusion additionally uses a Diophantine definition of $\mathbb Z$ in $K$.

### A1. A rational predicate for poles of odd order

Here and below existential tests are finite systems of polynomial equations, with finite disjunctions permitted. Over fields, invertibility is expressed by adjoining an inverse. We use the predicate $\Phi$ in [M. Jaswal and J. Ryan, *Hilbert's tenth problem over every number field*, §2.4, Lemma 2.10](https://hexagonmath.org/pdf/2612.01489v1). We state it explicitly because its use at geometric valuations is essential.

For $b\ne0$, choose $\epsilon$ from the union of $\{1,2,3,5,6,7,10,14\}$ and its multiple by $17$. Write $B=\epsilon b$ and $H=B(B-b^2)$. The test $\Phi(b)$ requires one such choice and $r,\omega$ with $BrH\omega\ne0$ making both

$$
B(B-r)(B+r),\qquad
B(B\omega^2-rH)(B\omega^2+rH)
$$

squares. Also allow $b=0$.

**Rational input.** For $0<b<1$ rational with square reduced denominator, $v_2(b)\ge4$ and $v_p(b)\ge2$ at $p=3,5,7,17$, the test has rational witnesses. This is precisely the part of Jaswal–Ryan Lemma 2.10(b) used below. Their proof refers to the simultaneous congruent-number twist result in [M. Jaswal, Theorem 1.2](https://doi.org/10.5281/zenodo.24135589).

**Geometric implication.** In any field of characteristic zero with a discrete valuation $v$ trivial on $\mathbb Q$, the test excludes negative odd $v(b)$. Indeed, if $v(b)$ is odd and negative then $v(B)=v(b)$ and $v(H)=3v(b)$. One of $r,rH$ has even valuation. In the first square take $X=B$, $L=r$. In the second multiply by $\omega^2$ and take $X=B\omega^2$, $L=rH$. For the choice with $v(L)$ even, $v(X)$ is odd. Then $X(X-L)(X+L)$ has valuation $v(X)+2\min(v(X),v(L))$, odd, which is impossible.

### A2. Forcing a constant on an arbitrary curve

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

### A3. Arbitrary transcendence degree and the constant field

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

### A4. Integer inputs and witnesses in every subring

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


