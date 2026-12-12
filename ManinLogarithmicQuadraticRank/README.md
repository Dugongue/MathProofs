# The rank threshold for one quadratic equation in prime logarithms

Fix a prime $p$ and normalize $\log_p p=0$. Let $q$ be a homogeneous quadratic form in $N$ variables and let $c$ be a scalar. Their coefficients are given by rational functions over $\mathbb Q$ in finitely many $p$-adic logarithms of rational primes. The question is whether
$$
 q(X)=c,\qquad X\in\mathbb Z^N .
$$
Rank means the rank of the symmetric matrix of $q$ over $\mathbb Q_p$. Only the rank is bounded. The number of ordinary integer coordinates is arbitrary.

**Theorem.** Assume OpenAI's [*The conjectures of Leopoldt and Gross–Kuz'min*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-conjectures-of-Leopoldt-and-Gross-Kuzmin-December-11-2026/paper.pdf) from the December 12 release.

* For rank at most two the problem is decidable uniformly, including forms which do not split over the coefficient field.
* There is a fixed rank-three formula $q_p$ and a right side $c_p(t)$ affine in $t\in\mathbb N$ for which the set of soluble parameters is computably enumerable complete. The coefficients of the form and of the affine right side are integer polynomials of degree at most two in the logarithms. The same formula and the same sets of integer solutions work at every prime.
* In the rank-three family all parameters have smooth $\mathbb Z_p$ solutions at every prime. The number of solutions modulo $p^e$ is $(p^e-p^{e-1})p^{e(N-2)}$ for all $e\ge1$.

This is an informal proof. Its algebraic parts hold unconditionally for indeterminates. The preprint identifies the logarithmic coefficient field with a rational function field. Local counts refer to the specified integral polynomial presentation.

## Rank at most two

Remove $\log_p p$ by substitution. By the stated input all remaining distinct prime logarithms are algebraically independent over $\mathbb Q$. Thus we can check denominators, compute ranks and work in $F=\mathbb Q(T_1,\ldots,T_s)$. A zero right side always works, and the zero form cannot attain a nonzero value. For the other cases diagonalization and division by a pivot give
$$
 U(X)^2-\Delta V(X)^2=C\ne0,
$$
with $U,V$ linear over $F$. In rank one take $V=0$ and $\Delta=1$. In rank two $\Delta\in F^\times$.

Let $L=F(\sqrt\Delta)$, taking a root in $F$ if available. Put $k=\overline{\mathbb Q}$, and work inside the field $E=k(T_1,\ldots,T_s)(\sqrt\Delta)$ with one fixed choice of root. Set
$$
 f=U+\sqrt\Delta V,\qquad g=U-\sqrt\Delta V .
$$
We need $f(X)g(X)=C$.

### A finite list of factor directions

Let $A,B\subset E$ be the finite-dimensional $k$-spaces spanned by the coefficients of $f,g$ respectively. In the tensor space $A\otimes_k B$ the multiplication map $\mu$ takes values in the span of products together with $C$. Consider the projective locus
$$
 Z=\{[a\otimes b]\in\mathbb P(A\otimes_k B)\mid
       \mu(a\otimes b)\in kC\}.
$$
It is closed by the rank-one minors and the linear equations on the product. No projective point of this locus has zero product, since $E$ is a field. Choose a linear functional taking $C$ to $1$. Its composite with multiplication is nonzero everywhere on $Z$. Thus $Z$ is entirely inside one affine chart and closed there. Being both affine and projective, it is finite by [the affine and proper criterion](https://stacks.math.columbia.edu/tag/01WN).

The list is effective. Square testing for $\Delta$ over $k(T_1,\ldots,T_s)$ and the associated constant field are detailed below. In the nonsplit case reduce products to the basis $1,\sqrt\Delta$ over the rational function field over $k$. In the split case use the chosen rational function root. Clearing denominators and comparing coefficients computes all required linear spaces over algebraic numbers. Normalize the affine chart coordinate to one and solve the zero-dimensional equations by Gröbner elimination. Concretely one can enumerate the algebraic roots of a nonzero elimination polynomial for each coordinate, then check all combinations, with the unit ideal giving the empty list. Each nonzero rank-one tensor specifies its two lines uniquely.

### Pullback to integer lattices

For each resulting pair of lines $(k a,k b)$ compute
$$
 \Lambda=\{X\in\mathbb Z^N\mid f(X)\in k a,\ g(X)\in k b\}.
$$
Line membership gives homogeneous linear equations over a number field. Expanding in a rational basis and taking Smith normal form gives an integer basis. If either form vanishes identically on this lattice, discard it. Otherwise choose $X_*$ on it with both values nonzero. This can be done by taking integer combinations of two vectors on which the respective forms are nonzero, avoiding at most two forbidden coefficients.

On $\Lambda$ the ratios
$$
 u(X)=f(X)/f(X_*),\qquad v(X)=g(X)/g(X_*)
$$
are linear in lattice coordinates and take values in $K=L\cap k$. We have to solve
$$
 u(X)v(X)=D,\qquad D=C/(f(X_*)g(X_*)).
$$
The denominator is nonzero and the line condition implies $D\in k$. Also $D\in F$ by the product formula, so $D\in\mathbb Q^\times$.

There are only two possibilities for $K$. Factor $\Delta$ over $\mathbb Q$ into a scalar and powers of normalized irreducible polynomials, allowing negative powers.

* If any power is odd, $\Delta$ remains nonsquare over $k(T_1,\ldots,T_s)$. Indeed a rational function square root over $k$ would give, after normalizing numerator and denominator separately by leading coefficients, a quotient fixed by all conjugations, since conjugation changes a root by at most a sign. Thus $\Delta$ would be a rational scalar times a square over $F$. In this nonsplit case $K=\mathbb Q$, since a nonrational constant in the quadratic extension would generate it over $F$ and make it split over $k$.
* Otherwise $\Delta=d R^2$ with $R\in F^\times$ and a squarefree integer $d$. Then $K=\mathbb Q$ for $d=1$ and $K=\mathbb Q(\sqrt d)$ otherwise.

When $K=\mathbb Q$, clear denominators in the two linear forms and in their product equation. The resulting integer linear forms must multiply to a fixed nonzero integer. Try its finitely many ordered signed factor pairs and solve the simultaneous integer linear equations.

For quadratic $K$, conjugation interchanges $f$ and $g$, so $v=\bar u$. Choose a positive common denominator $h$ so that $hu$ maps the lattice into $\mathbb Z[\sqrt d]$ and $M=h^2D$ is integral. Compute the image lattice $\Gamma$ of pairs of coefficients. The remaining problem is
$$
 a^2-db^2=M\ne0,\qquad (a,b)\in\Gamma\subseteq\mathbb Z^2.
$$
In lattice rank at most one this is immediate by substitution of a generator. For $d<0$ the form is positive definite and a finite search suffices. Otherwise take $m=[\mathbb Z^2:\Gamma]$ in rank two. By [Pell's theorem](https://kconrad.math.uconn.edu/blurbs/ugradnumthy/pelleqn2.pdf), search finds a unit $\epsilon>1$ of norm one in $\mathbb Z[\sqrt d]$. Take a positive power $\delta$ congruent to one modulo $m$, which exists by finiteness of the residue unit group. Multiplication by any power of $\delta$ preserves $\Gamma$ since $m\mathbb Z^2\subseteq\Gamma$. Every solution can be moved to one with
$$
 1\le |a+b\sqrt d|<\delta,\qquad |a-b\sqrt d|\le |M|.
$$
Both coordinates are then bounded by $\delta+|M|$. This finishes the decision procedure.

## Rank three

Choose a computably enumerable complete set containing $0,1$, for instance $\{0,1\}\cup(2+H)$ for the halting set $H$. By the Davis–Putnam–Robinson–Matiyasevich theorem, four squares for natural variables, and naming intermediate products, there is a fixed integer quadratic system accepting this set. Keep the parameter only in the equation $x_1=t$.

For $v=(1,x_1,\ldots,x_m)^{\mathsf T}$ write the equations as linear conditions
$$
 \mathcal L(P)=d_0+t d_1
$$
on the symmetric matrix $P=vv^{\mathsf T}$. Include $P_{00}=1$ and use $P_{0i}$ for $x_i$. Compute integral symmetric particular solutions at $0$ and $1$ by Smith normal form. They exist by the choice of set. Affine interpolation gives an integral symmetric particular solution $P_*(t)$ for every integer $t$. Compute a basis $K_\nu$ of the integral kernel in the symmetric matrices.

Fix distinct primes $\ell_*,\ell_0,\ldots,\ell_m$ and put $T_i=\log_p\ell_i-\log_p\ell_*$. These values are algebraically independent at every prime. Outside the list they are independent linear forms in algebraically independent logarithms. At $\ell_*$ the common term vanishes. At $\ell_j$ the value $T_j$ recovers the negative common term and hence the remaining prime logarithms. Each $T_i$ belongs to $p\mathbb Z_p$ by the logarithm series on principal units, removing the sign at $2$ and the powers of $p$ by normalization.

The linear functional $\Phi(P)=T^{\mathsf T}PT$ is injective on integer symmetric matrices by comparison of the distinct quadratic monomials, with off-diagonal coefficient $2P_{ij}$. Use the form
$$
 (T^{\mathsf T}a)^2+b\left(y+\sum_\nu z_\nu\Phi(K_\nu)\right)
 =1+\Phi(P_*(t)).
$$
Its three linear coordinates $T^{\mathsf T}a$, $b$ and the parenthesized form are independent over $\mathbb Q_p$. Hence its rank is exactly three.

For ordinary integer variables, constant and quadratic coefficient comparison gives
$$
 by=1,\qquad aa^{\mathsf T}+b\sum_\nu z_\nu K_\nu=P_*(t).
$$
Applying $\mathcal L$ forces $a_0^2=1$, so $v=a_0a$ recovers a solution of the original system. Conversely each such $v$ has four lifts, with independent choices $a=\pm v$ and $b=y=\pm1$. For each choice the kernel coordinates are unique. The equivalence is independent of $p$.

Finally modulo $p$ the equation is $by=1$. At every precision choose any unit $b$ and arbitrary $a,z$. The linear equation determines $y$ uniquely and has unit derivative in that variable. The same description over $\mathbb Z_p$ proves lifting and the stated local count. Thus the rank-three construction keeps the local equations smooth even at $2$.
