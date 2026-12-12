# How much can one Diophantine witness encode?

## Results and scope

A uniform one-witness test for a predicate on integer parameters $a$ is an equivalence with

$$
\exists t\in S\quad G(a,t)=0,\qquad G\in\mathbb Z[a,T],
$$

where $S$ is either $\mathbb Z$ or $\mathbb N=\{0,1,\ldots\}$. The same polynomial must work throughout the parameter domain. We also allow a fixed finite disjunction of such tests, each with its own choice of $S$. Degree below means degree in $T$.

We prove three bounds.

* The two conditions $m\mid a$ and $m\mid b$ together require **exactly two witnesses** in this model, even if all three inputs are positive. The obstruction persists if the test need only be sound when $m$ is a prime power and must be complete for all positive instances.
* Testing whether $a_i$ are simultaneous $d_i$-th powers has optimal one-witness degree $\prod_i d_i$ for prescribed integers $d_i\ge2$. The lower bound holds on positive inputs, even for a finite disjunction, and requires no monicity.
* A triangular list of monic root equations of degrees $d_i$, any finite list of polynomial equalities, and one divisibility test whose divisor is nonzero on all complex branches admit a single integer witness of degree $\prod_i d_i$. More divisibilities can be included under a condition on their common prime factors. We also give an elementary quartic formula with explicit inverse for two nested square roots and a congruence.

These results concern one way to reduce the number of unknowns in Hilbert's tenth problem. [Sun and Xie, Theorem 1.1 and Proposition 9.3](https://hexagonmath.org/pdf/2612.00568v1), report representations of every computably enumerable subset of $\mathbb N$ with five unrestricted integer witnesses, or three unrestricted witnesses and one nonnegative witness. Their preprint [discloses mixed human and AI authorship](https://hexagonmath.org/2612.00568v1). Their Lemmas 3.1, 9.1 and 9.2 already give a method for separating algebraic branches, a rule for combining congruences, and a quartic norm in the absence of additional equalities. We use these ideas below and distinguish the extra conclusions. The proofs here are independent of the preprint's undecidability claim.

## 1. Polynomial roots forced by uniform completeness

We use the integer form of Hilbert irreducibility. For an irreducible polynomial over $\mathbb Q(X_1,\ldots,X_r)$ in $T$ of degree at least two, after clearing denominators and removing content, the integer specializations in $[-H,H]^r$ that become reducible have cardinality $o(H^r)$. We can also discard degree drops and zeros of any finite list of nonzero polynomials, each costing $O(H^{r-1})$ points by induction on $r$. See [Castillo and Dietmann, Corollary 2](https://arxiv.org/pdf/1602.00314#page=2).

**Lemma 1.** Suppose a finite list of nonzero polynomials $G_j(X,T)\in\mathbb Q[X,T]$ accepts every strictly positive integer tuple $X$, with witnesses in the respective sets $S_j$. List all their polynomial roots $P\in\mathbb Q[X]$, keeping the index $j$ with each root. Fix a positive integer $D$ clearing all coefficients of these roots, taking $D=1$ if the list is empty. For every residue vector $c$ modulo $D$, some listed root satisfies $P(c)\in\mathbb Z$. Moreover, for that root either $S_j=\mathbb Z$, or $P=0$, or the leading homogeneous part of $P$ is positive somewhere in the strictly positive real orthant.

**Proof.** Factor all $G_j$ over $\mathbb Q(X)$ in the variable $T$. For every rational function root $A/B$ that is not polynomial, write $A,B\in\mathbb Z[X]$ relatively prime over $\mathbb Q$ with $B$ nonconstant. There are infinitely many primes $p$ admitting a residue vector with $B=0$ and $A\ne0$ modulo $p$. Indeed, keep one variable in which $B$ has positive degree. Specialize the other variables to integers preserving that degree and the nonvanishing of the resultant with $A$. This is possible by coprimality over the field of the other variables and Zariski density of integer tuples. The resulting nonconstant univariate denominator has values divisible by infinitely many primes. To see this last fact for $f$, choose $b$ with $f(b)=u\ne0$. For any proposed finite list of primes with product $L$, the integer polynomial $f(b+uLz)/u$ is nonconstant and congruent to $1$ modulo $L$, so some value has a prime factor outside the list. Exclude primes dividing the nonzero specialized resultant.

Choose distinct such primes away from $D$, one for each nonpolynomial root. By the Chinese remainder theorem impose all the indicated residue vectors together with $X\equiv c\bmod D$. On this full arithmetic progression no such rational function can take an integer value where defined.

Choose a small open box inside $(0,1)^r$ on whose closure every nonzero polynomial root's leading homogeneous part is nonvanishing and of constant sign. Upon scaling by $H$ the box contains $\gg H^r$ points of the progression. For large $H$ the sign of each nonzero polynomial root there equals the sign of its leading part. Exclude all zeros of denominators, nonzero prefactors in the factorizations, and leading coefficients, and exclude reducible specializations of the irreducible factors of degree at least two. The exclusions cost $o(H^r)$ points by the result just cited.

At a remaining point the promised witness must come from a polynomial root. Its integrality depends only on $X\bmod D$, since $DP$ has integral coefficients. A nonzero polynomial supplying a nonnegative witness has positive leading part on the chosen box. This proves the lemma. $\square$

**Corollary 2.** If all witnesses are unrestricted integers, acceptance of the strictly positive orthant implies acceptance of all integer tuples.

Indeed the polynomial identity $G_j(X,P(X))=0$ holds everywhere, and every residue vector has a root integral on that whole class. An identically zero test also gives the conclusion immediately. In particular, a uniform replacement of an arbitrary nonnegative witness by one signed witness is impossible. Applied to the family $Z-a=0$ with $Z\ge0$, such a replacement would test $a\ge0$ by one signed witness.

## 2. Two divisibilities with a shared modulus

The local fact needed for this result concerns just one polynomial in two variables.

**Lemma 3.** Suppose $F(X,Y)\in\mathbb Q[X,Y]$. Outside any prescribed finite set one can choose a prime $p$ and $x,y\in\mathbb Q_p$ with
$$
 F(x,y)\in\mathbb Z_p,\qquad (x,y)\notin\mathbb Z_p^2.
$$
Both conditions hold on a product of sufficiently small open balls around $(x,y)$.

**Proof.** The constant case follows by avoiding its denominator and taking $x=1/p$. In the nonconstant case, over $\overline{\mathbb Q}$ choose an irreducible component of the affine curve $F=0$ and take its nonsingular projective model. At least one coordinate function is nonconstant, hence has a pole on the model. At such a point, expand both functions as formal Laurent series in a local parameter $s$. Here we use the [standard projective model theorem for curves](https://stacks.math.columbia.edu/tag/0BXX). The local ring is a discrete valuation ring with residue field $\overline{\mathbb Q}$, so the coefficients are obtained by successively subtracting the residue and dividing by $s$, after removing any pole.

Let $h\ge1$ be the larger pole order and $d$ the total degree of $F$. Truncate the two series through exponent $dh$, obtaining Laurent polynomials $u(s),v(s)$. Every changed monomial in the substitution has error of order at least $dh+1-(d-1)h>0$. Since the initial substitution gave zero,
$$
 F(u(s),v(s))\in\overline{\mathbb Q}[s].
$$
At least one Laurent polynomial still has a pole.

All coefficients now involved belong to a single number field $K$. For infinitely many primes $p$ this field embeds in $\mathbb Q_p$. Indeed, take an integral primitive element and apply the elementary prime-divisor argument in Lemma 1 to its minimal polynomial. Outside the discriminant the resulting root modulo $p$ is simple, so it lifts by Hensel's lemma. Excluding finitely many more primes makes every nonzero coefficient of $u,v,F$ a $p$-adic unit under the embedding, by clearing denominators of the coefficients and their inverses. Set $s=p$ in the truncated expressions. Then $F(u(p),v(p))$ is integral at $p$, whereas the lowest term of the coordinate having a pole has strictly smaller valuation than all its other terms and has negative valuation. The asserted open neighborhoods exist by continuity and the fact that $\mathbb Z_p$ is both open and closed. $\square$

**Theorem 4.** No fixed finite disjunction of one-witness polynomial tests with signed or nonnegative integer witnesses can be complete on all positive triples satisfying $m\mid a$ and $m\mid b$ and sound on all positive triples with prime-power $m$.

**Proof.** Suppose such tests $G_j(m,a,b,T)$ exist. None is identically zero, by soundness. Substitute
$$
 a=mX,\qquad b=mY.
$$
This substitution is injective on the polynomial ring, and the resulting list accepts every positive integral $(m,X,Y)$. Apply Lemma 1 with residue vector $(1,0,0)$ modulo its common denominator $D$. We obtain an identity
$$
 G_j(m,mX,mY,P(m,X,Y))=0,\qquad P(1,0,0)\in\mathbb Z.
$$
Choose real numbers $c_1,c_2>0$ such that if the witness must be nonnegative and $P$ is nonzero, its leading homogeneous part is positive at $(1,c_1,c_2)$. This is possible by rescaling the positive vector in Lemma 1.

Apply Lemma 3 to $F(X,Y)=P(0,X,Y)$ with $p\nmid D$. Inside the resulting open balls choose $x_0,y_0\in D\mathbb Z[1/p]$, possible by density in $\mathbb Q_p$. Fix $k\ge0$ large enough that the product of the cosets
$$
 x_0+p^k\mathbb Z_p,\qquad y_0+p^k\mathbb Z_p
$$
lies in those balls. On this product the valuations of both coordinates are bounded below. Consequently, for all sufficiently large $e$, uniformly on this product,
$$
 P(p^e,X,Y)-P(0,X,Y)\in\mathbb Z_p,
$$
since every monomial of the difference contains a factor $p^e$ and there are only finitely many monomials.

Let $e$ tend to infinity through positive integers satisfying $p^e\equiv1\bmod D$. Write $m=p^e$. Choose
$$
 X\in x_0+Dp^k\mathbb Z,\qquad Y\in y_0+Dp^k\mathbb Z,\qquad
 X=c_1m+O(1),\quad Y=c_2m+O(1)
$$
by rounding on the two real arithmetic progressions. For large $e$, $mX,mY$ are positive integers because the only denominators divide a fixed power of $p$. At least one of $X,Y$ is nonintegral at $p$, so at least one of the two divisibilities fails.

Yet $P(m,X,Y)\in\mathbb Z_p$ by construction. It is also in $\mathbb Z[1/p]$, since $(m,X,Y)\equiv(1,0,0)$ modulo $D$ in that ring and $DP$ has integral coefficients. Explicitly, the difference of the two values of $DP$ belongs to $D\mathbb Z[1/p]$. Thus $P(m,X,Y)$ is an ordinary integer. If nonnegativity is required, it is either zero identically or positive for all sufficiently large $e$ by the choice of $(1,c_1,c_2)$ and the leading-term asymptotic. The polynomial identity therefore gives a forbidden witness at a prime power. $\square$

Two witnesses suffice by the single equation
$$
 (a-mX)^2+(b-mY)^2=0.
$$
Both quotient witnesses are positive on positive instances. This proves exactness. In particular, packing an arbitrary family of congruences into one witness by a rule that ignores overlaps of the moduli is impossible. The primes causing the failure in the proof can avoid any fixed finite list.

## 3. An optimal lower bound for simultaneous powers

**Theorem 5.** Fix $d_1,\ldots,d_r\ge2$ and $N=\prod_i d_i$. Suppose a finite disjunction of one-witness polynomial tests is correct on positive inputs for
$$
 a_i\in\{x^{d_i}:x\in\mathbb Z\}\qquad(1\le i\le r).
$$
At least one test has degree at least $N$ in its witness.

**Proof.** Substitute $a_i=X_i^{d_i}$. The transformed tests are nonzero, since each substitution is injective and an identically zero test would accept false instances. They accept the positive orthant. Lemma 1 supplies a polynomial root $P(X)$ of one transformed test with integral values on a whole class $X\equiv c\bmod D$ and with the sign property of that lemma.

The group $\prod_i\mu_{d_i}$ of coordinatewise roots of unity acts by multiplication on $X_i$ and fixes all substituted coefficients. We claim that the stabilizer of $P$ is trivial. Otherwise it contains an element of prime order $\ell$, acting by $X_i\mapsto\zeta^{e_i}X_i$ with $\zeta$ a primitive $\ell$-th root, $0\le e_i<\ell$, and not all $e_i$ zero. For $e_i\ne0$ we have $\ell\mid d_i$. Every monomial $X^\alpha$ occurring in $P$ satisfies
$$
 \sum_i e_i\alpha_i\equiv0\pmod\ell.
$$

Put $q=1+D^\ell$. This number is congruent to $1$ modulo $D$ and lies strictly between consecutive $\ell$-th powers. For any positive integers $x_i\equiv c_i\bmod D$, let $z_i=x_iq^{e_i/\ell}$ with positive real roots. Every monomial at $z$ equals the same monomial at $x$ times a nonnegative integral power of $q$. It follows that $P(z)-P(x)\in\mathbb Z$ by clearing the denominator $D$. Thus $P(z)$ is integral. If a nonnegative witness is required and $P\ne0$, choose a positive vector $v$ where its leading part is positive and choose $x_i$ in the prescribed residue classes within bounded distance of $L v_i q^{-e_i/\ell}$ for large real $L$. Then $P(z)>0$. If $P=0$ the sign requirement is automatic.

All $z_i^{d_i}$ are positive integers. For any $e_i\ne0$, some prime has valuation in $q$ not divisible by $\ell$, and hence its valuation in $z_i^{d_i}=x_i^{d_i}q^{e_i d_i/\ell}$ is not divisible by $d_i$. The test nevertheless accepts by its polynomial root identity, a contradiction.

The orbit of $P$ therefore consists of $N$ distinct roots of one transformed polynomial over $\mathbb C(X)$. Its degree is at least $N$. The substitution in the parameters preserves the witness degree. $\square$

## 4. A matching construction with equalities and congruences

**Theorem 6.** Let $p$ denote an integer parameter tuple. Consider successive equations
$$
 f_i(p,Z_1,\ldots,Z_i)=0,\qquad 1\le i\le r,
$$
each monic of degree $d_i\ge1$ in $Z_i$, with integer polynomial coefficients. Let $E_j,\delta,\eta$ be integer polynomials in the parameters and coordinates. Assume $\delta$ never vanishes on the complex solutions of the successive equations at the parameter values under consideration. The integral solutions satisfying all $E_j=0$ and $\delta\mid\eta$ correspond bijectively to the distinct integer roots of a single polynomial in $\mathbb Z[p,T]$ of degree exactly $N=\prod_i d_i$ in $T$ at each such parameter. One may arrange for all these integer roots to be positive.

**Proof.** Denote the quotient by the successive monic equations over $\mathbb Z[p]$ by $\mathcal B$. Successive monic division gives a free basis of $N$ monomials with each exponent below its respective $d_i$. For $g\in\mathcal B$ let $M_g$ represent multiplication by $g$. Write $F=\sum_j E_j^2$ and choose
$$
 H=2+\sum_{g\in\{Z_1,\ldots,Z_r,\delta,\eta,F\}}\sum_{i,j}(M_g)_{ij}^2.
$$
At every integral parameter we have $|g(z)|<H$ on every complex solution $z$, called a branch. Indeed evaluation is a nonzero left eigenvector of the multiplication matrix, whose absolute row sums are bounded by the sum of squares of its integer entries.

Instead of adding any extra determinant conditions for the equalities set
$$
 D=H\delta,\qquad Y=H\eta+F.
$$
On an integral branch, $D\mid Y$ forces $H\mid F$, so $F=0$ and $\delta\mid\eta$. Conversely these conditions imply $D\mid Y$. The equality $F=0$ is equivalent on integral branches to all the prescribed equalities. This device keeps the degree at $N$ even with arbitrarily many equalities.

Each branch generates a number field of degree at most $N$, and its coordinates are algebraic integers by successive monicity. All conjugate branches satisfy the same bounds. A nonzero $\delta(z)$ has modulus at least $H^{-(N-1)}$ by taking its norm. A nonzero difference of corresponding coordinates on two branches has modulus at least $1/K$, where $K=(2H)^{N^2}$, by the same argument in the compositum of degree at most $N^2$. Consequently
$$
 |Y(z)/D(z)|\le R,\qquad R=2H^N.
$$
Use the separation construction of [Sun and Xie, Lemma 3.1](https://hexagonmath.org/pdf/2612.00568v1#page=6) with
$$
 B=1+4HK,\qquad \Gamma=\sum_{i=1}^r B^{i-1} Z_i,\qquad V=1+4KR.
$$
At the largest index $j$ where two branches differ the corresponding contribution to the difference of $\Gamma$ has modulus at least $B^{j-1}/K$. The remaining contributions have total modulus at most $2HB^{j-1}/(B-1)=B^{j-1}/(2K)$. Thus the values of
$$
 \Theta=V\Gamma+Y/D
$$
are distinct on distinct branches, since $V/(2K)>2R$.

Take the single determinant
$$
 G(p,T)=\det\!\big(M_D(TI-VM_\Gamma)-M_Y\big).
$$
After specializing $p$ and $T$ over $\mathbb C$, the determinant vanishes exactly when the represented element is a nonunit. Indeed a bijective multiplication map gives an inverse by taking the preimage of $1$. A nonunit lies in a maximal ideal, whose residue field is $\mathbb C$ since the algebra is finite dimensional over $\mathbb C$. Such ideals give precisely the complex branches by evaluation. Hence the roots are exactly $\Theta(z)$. This argument permits repeated roots of the original equations. The leading coefficient $\det M_D$ is nonzero by the hypothesis on $\delta$.

If $\Theta(z)$ is rational, every embedding of the branch field into $\mathbb C$ fixes this value and so fixes $z$ by separation. Its coordinates are rational algebraic integers, hence ordinary integers. On an integral branch $\Theta$ is integral exactly when $D\mid Y$. This gives the bijection. To make all integer roots positive, translate them by the integer polynomial $1+R+VH\sum_{i=1}^r B^{i-1}$, which exceeds the modulus of every root. $\square$

Taking $f_i=Z_i^{d_i}-a_i$, no equalities, $\delta=1$ and $\eta=0$ proves the matching upper bound in Theorem 5. Here $Y=0$, so one can simply use the monic determinant $\det(TI-VM_\Gamma)$ before translation.

**Several congruences.** Suppose there are $s\ge1$ divisibilities $\delta_i\mid\eta_i$, with every $\delta_i$ nonvanishing on every complex branch. Assume that, on each integral branch, primes dividing two or more moduli belong to a given fixed finite set $S$. Put
$$
 \Delta=\prod_i\delta_i,\qquad \xi_i=\eta_i\prod_{j\ne i}\delta_j,\qquad
 W=\prod_{p\in S}p.
$$
One can use
$$
 \delta=\Delta^s,\qquad \eta=\sum_{i=1}^s W^{i-1}\xi_i^s
$$
in Theorem 6. Indeed each separate test is equivalent to $\Delta\mid\xi_i$. If a test fails at a prime $p\in S$, the finite valuations of the summands are distinct modulo $s$, and the smallest is below $s v_p(\Delta)$. If it fails at $p\notin S$, only one summand has valuation below that threshold. In either case the sum fails the combined test. The forward implication is immediate. This is the valuation argument of [Sun and Xie, §3](https://hexagonmath.org/pdf/2612.00568v1#page=5), with each $\xi_i$ raised to the power $s$ as required by the valuations. The same proof works for a supplied polynomial $W$ having valuation exactly one at every prime shared by two moduli, and valuation zero or one at each other prime dividing $\Delta$. Theorem 4 explains why no unrestricted version can cover two identical arbitrary moduli.

## 5. An elementary quartic with explicit recovery

For integers $a,b,c,m,n,u,v,h$ with $m\ne0$ consider
$$
 x^2=a,\qquad y^2=b+cx,\qquad n+ux+vy+hxy=mk.                 \tag{1}
$$
An arbitrary polynomial in $x,y$ in the last equation reduces to this form by first replacing $y^2$ and then $x^2$. Thus the last equation can encode any one polynomial congruence with parameter-only modulus.

Define
$$
 \begin{aligned}
 r&=v+m\big(2+v^2+(h^2a)^2\big),\\
 L&=(r^2+ah^2)b+2rhca,\\
 H&=(r^2+ah^2)c+2rhb,\\
 s&=u+m(2+u^2+L^2+H^2),\\
 w&=mT-n,\qquad Q=w^2+as^2-L,\qquad D=2sw+H.
 \end{aligned}
$$

**Theorem 7.** Integral triples in (1) are in bijection with the distinct integer roots of
$$
 Q^2-aD^2=0.                                                    \tag{2}
$$
Its leading coefficient is $m^4$ and no uniform one-witness test for (1) can have smaller witness degree.

**Proof.** Since $|m|\ge1$ and $z^2\ge |z|$ for integers, $|r|>|h^2a|$ and $|s|>\max(|L|,|H|)$. In particular $r+hx$ cannot vanish if $x^2=a$, since $r^2>|h^2a|$. For any such $x$, expansion gives
$$
 (w-sx)^2-(r+hx)^2(b+cx)=Q-Dx.
$$
Given a triple, take
$$
 T=k+\frac{s-u}{m}x+\frac{r-v}{m}y.
$$
Both displayed fractions are integers, and $w=sx+(r+hx)y$, so the identity gives $Q=Dx$ and hence (2).

Conversely, if $D\ne0$ at an integer root, take $x=Q/D$. Then $x^2=a$, so $x$ is integral by reducing the fraction to lowest terms. Put $y=(w-sx)/(r+hx)$. The identity shows $y^2=b+cx$, so $y$ too is integral. If $D=0$, then $|s|>|H|$ forces $w=0$ and hence $H=0$. Now $Q=0$ gives $as^2=L$, whence $a=0$ by $|s|>|L|$. It follows that $r^2b=L=0$, giving $b=0$. The only possible pair is $x=y=0$, which works.

In either case the identity $w=sx+(r+hx)y$ gives the integral value
$$
 k=T-\frac{s-u}{m}x-\frac{r-v}{m}y
$$
and recovers (1). This proves both existence and uniqueness. The quartic term comes solely from $w^4$. For optimality set $c=n=u=v=h=0$ and $m=1$. The predicate then tests independent squareness of $a$ and $b$, requiring degree at least four by Theorem 5. $\square$

The quartic has the iterated norm shape of [Sun and Xie, Lemma 9.2](https://hexagonmath.org/pdf/2612.00568v1). The displayed choice of shifts allows direct recovery, including at the singular specializations, without a separate estimate on complex branches.

## 6. Consequences for few-variable undecidability

An equation with $q$ other integer unknowns and an auxiliary block of the form (1) can use $q+1$ unknowns in place of $q+3$ whenever the remaining requirements on the block have already been incorporated in (1). More generally Theorem 6 replaces any number of successive monic roots, equality tests and admissible quotient witnesses by one. Its degree bound is sharp as a uniform bound depending only on the degrees of the successive equations.

The two obstructions concern different attempts to reduce the witness count further. Corollary 2 rules out a uniform one-signed-witness substitution for an arbitrary nonnegative variable while holding all other parameters fixed. Theorem 4 rules out joining two independent divisibilities with a common arbitrary modulus in a single witness, even allowing a sign constraint. Neither obstruction excludes a representation exploiting special relations among the other unknowns.

In particular, in the five-integer construction of [Sun and Xie, Proposition 9.3](https://hexagonmath.org/pdf/2612.00568v1#page=62), the two algebraic roots already use one terminal witness. A separate variable $v$ enters the auxiliary modulus through $(2v+1)^2$ and changes the fast recurrence. The quartic does not remove $v$. Obtaining four unrestricted integer unknowns by that route would require an additional argument tying this modulus choice to the other witnesses or a different way of enforcing the sign. We have not determined the least number of integer unknowns for undecidability.
