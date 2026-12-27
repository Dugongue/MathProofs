# Individual critical values generating cyclotomic fields at every level

Let $f$ be the normalized weight-two newform on $\Gamma_0(11)$. For every $r\ge1$ and every even primitive Dirichlet character $\chi$ of conductor $7^{r+1}$, put

$$
K=\mathbb Q(\chi),\qquad
A_\chi=-\frac{\tau(\bar\chi)L(f\otimes\chi,1)}{\Omega},
\qquad B_\chi=A_\chi\overline{A_\chi},
$$

where $\tau$ uses the positive additive exponential. A single rational multiple $\Omega$ of a real period, independent of $r$ and $\chi$, is specified below. The character order $m$ is either $7^r$ or $3\cdot7^r$, and $K=\mathbb Q(\mu_m)$. Write $K^+$ for its maximal real subfield.

**Theorem.** All these central values are nonzero. The normalized values are simultaneous in the coefficient embeddings and satisfy

$$
\mathbb Z_7[A_\chi]=\mathcal O_K\otimes\mathbb Z_7,\qquad
\mathbb Z_7[B_\chi]=\mathcal O_{K^+}\otimes\mathbb Z_7.
$$

The first equality uses the full product of local rings, including both factors when $3\mid m$. In particular

$$
\mathbb Q(B_\chi^j)=K^+,\qquad
\mathbb Q(A_\chi^j)=
\begin{cases}K^+&m\mid j,\\ K&m\nmid j\end{cases}
\qquad(j\ge1).
$$

The field assertions concern the indicated period normalization. Multiplying by arbitrary coefficient-field units would change the question. The proof uses three moments at conductor $49$, propagated by the Hecke relation. The second moment detects information that the first derivative loses on passing to absolute squares.

## A finite test for several modular factors

More generally let $p$ be odd, $g$ a rational weight-two newform of level $N$ with trivial character, $p\nmid N$, and $\omega_g=2\pi i g(z)\,dz$. Write $J_g(x)$ for the real part of its integral from $x$ to infinity divided by a chosen real period. Assume all symbols used are $p$-integral rationals and that $a_p(g)$ is a $p$-adic unit. For $s\ge2$, $a$ prime to $p$, put

$$
q(a)=\frac{a^{p-1}-1}{p}\pmod p,\quad
M_{j,s}(\theta)=
\sum_{a\in(\mathbb Z/p^s)^\times}
\theta(a)J_g(a/p^s)q(a)^j\pmod p ,
$$

where $\theta$ is an even character modulo $p$, embedded into $\mathbb Z_p$, and $q^0=1$. For $0\le j<p-1$ one has

$$
M_{j,s}(\theta)=a_p(g)^{s-2}M_{j,2}(\theta).
$$

Indeed the weight-two Hecke relation integrated along a path is

$$
\sum_{v=0}^{p-1}J_g((x+v)/p)=a_p(g)J_g(x)-J_g(px).
$$

Lifting a unit from $p^s$ to $p^{s+1}$ preserves the weight $\theta q^j$. In the subtracted term group by residue modulo $p^{s-1}$. For $s\ge3$ the weight is constant on each group of $p$ lifts. For $s=2$ the $p$ values $q(a+vp)$ run through the residue field by the binomial theorem, and the sum of their $j$-th powers vanishes for $j<p-1$. This proves the recurrence.

Choose a surjective homomorphism $e_s:(\mathbb Z/p^s)^\times\to\mathbb Z/p^{s-1}$ reducing to $q$. This exists by cyclicity and the nonzero homomorphism $q$ on the principal units. With exponents represented by nonnegative integers form

$$
F_{\theta,s}(X)=\sum_a \theta(a)J_g(a/p^s)X^{e_s(a)}.
$$

Every even primitive $\bar\chi$ of conductor $p^s$ has the form $\theta(a)\xi^{e_s(a)}$ with $\xi$ primitive of order $p^{s-1}$. The normalized value is $F_{\theta,s}(\xi)$. This follows by summing the Fourier expansions at the translates $a/p^s+iy$ with character weights and integrating down to $y=0$. The Gauss sum kills the nonunits, the vertical integral contributes the minus sign, and evenness permits replacing the integrals by real parts. Equivalently one uses the Mellin integral of the twisted cusp form. Coprimality with the level ensures the primitive twist has exactly this Dirichlet series. The formula gives equivariance in all coefficient embeddings.

The zeroth and first moments are the reductions of $F(1)$ and $F'(1)$. If the first moment at level two is nonzero then

$$
\mathbb Z_p[F_{\theta,s}(\xi)]=\mathbb Z_p[\xi].
$$

In fact $F(\xi)-F(1)$ is a unit times $\xi-1$. A uniformizer of this totally ramified extension generates its integer ring over $\mathbb Z_p$, by successive expansion in the uniformizer and completeness of the finite generated algebra. More generally the same criterion applies to any polynomial or Laurent polynomial expression in these values, testing the derivative at $1$ after accounting for the Hecke factors. For example, for several such forms with nonzero zeroth moments and a common wild character, the product generates the local ring if

$$
\sum_g\frac{M_{1,2}^{g}(\theta_g)}{M_{0,2}^{g}(\theta_g)}\ne0
\quad\text{in }\mathbb F_p.
$$

Here all tame components are fixed in the chosen local embedding. The product rule proves the assertion. Replacing a wild character by its $u$-th power for $p\nmid u$ multiplies its summand by $u$.

For a trivial tame component there is a criterion requiring no symbol table at $p^2$. Suppose $J_g(0)$ is a $p$-adic unit. Then

$$
M_{0,2}(1)=(a_p(g)-1)^2J_g(0),\qquad
2M_{1,2}(1)=-q(N)M_{0,2}(1)
\quad\text{in }\mathbb F_p .
$$

Indeed the sum over nonzero residues at level $p$ is $(a_p(g)-2)J_g(0)$ by the Hecke relation. Lifting to $p^2$ multiplies that sum by $a_p(g)$ and subtracts $(p-1)J_g(0)$. For the second identity the Fricke sign is negative by the nonzero period. The path calculation in the section on powers below works verbatim with $N$ in place of eleven. It replaces $a$ by $-(Na)^{-1}$ and hence $q(a)$ by $-q(N)-q(a)$. In particular for a product of forms with unit initial periods, $a_p(g)\not\equiv0,1\bmod p$ and $q(\prod_g N_g)\ne0$, every common primitive wild twist gives a normalized product generating the whole local cyclotomic integer ring. This test uses only the levels, the initial periods and the good Hecke eigenvalues.

## Exact level-eleven symbols

For a modular symbol from $\gamma 0$ to $\gamma\infty$, with $\gamma\in\operatorname{SL}_2(\mathbb Z)$ of bottom row $(c,d)$, write $h_{c/d}$ for the real part of the integral of $\omega_f$. The index is projective modulo eleven. Reflection gives $h_{-x}=h_x$. Reversing the edge and cycling an ideal triangle give

$$
h_x=-h_{-1/x},\qquad
h_{c/d}+h_{d/(-c-d)}+h_{(-c-d)/c}=0 .
$$

Consequently $h_1=0$, $h_3=-h_4$, $h_2=-h_5=-2h_4$, using the triangle at $(2,1)$. The normalized form is $\eta(z)^2\eta(11z)^2$ by the eta-product criterion and dimension one. Its initial expansion is $q-2q^2-q^3+2q^4+q^5+2q^6-2q^7+\cdots$. At $x=0$ the Hecke relation for $2$ gives $-2h_0=3h_0-h_6$, hence $h_0=2h_4/5$. Here the path from $1/2$ to infinity was split at zero.

Take $\Omega=h_4/5$. The endpoints for $h_4$ lie over the same cusp of $X_0(11)$, so this is a rational period on the positive homology line. It is nonzero. Otherwise all the displayed symbols vanish, and the ideal triangulation would give vanishing real periods on every cycle, impossible for a nonzero holomorphic differential on a compact curve. In the order $0,1,\ldots,10,\infty$ the symbols divided by $\Omega$ are

$$
(2,0,-10,-5,5,10,10,5,-5,-10,0,-2).
$$

Thus $J_f$ is integral at every rational point by continued fractions. The following table supplies the only further finite input. For $1\le a\le24$, $7\nmid a$, the value $J_f(a/49)$ is $-13$ for

$$
a\in\{2,6,15,16,18,19,20,22,23,24\}
$$

and $12$ otherwise. To verify the table recursively start with $J_f(0)=2$. For reduced $0<a<b$ take $1\le d<b$ with $ad\equiv1\bmod b$, set $c=(ad-1)/b$, and use

$$
J_f(a/b)=J_f(c/d)-h_{d/b}/\Omega.
$$

This is subdivision at the Farey neighbor $c/d$. For example $J_f(2/49)=J_f(1/25)-h_{25/49}/\Omega$.

For the three tame characters, indexed by reductions $a^i$ with $i=0,2,4$, summing the table and its reflection gives

| $i$ | $M_{0,2}$ | $M_{1,2}$ | $M_{2,2}$ |
|---|---|---|---|
| 0 | 4 | 3 | 1 |
| 2 | 4 | 5 | 4 |
| 4 | 1 | 2 | 3 |

All entries are modulo seven. In particular every value is a local unit at every prime over seven. Since $a_7=-2$, the same rows at conductor $7^s$ are multiplied by the common unit $(-2)^{s-2}$.

## Separating the embeddings

For trivial tame character the first derivative test proves the first ring equality. For nontrivial tame character the two primes of the cubic-character value field $\mathbb Q(\mu_3)$ over seven give the rows $2,4$. Each projection generates its local integer ring. Their zeroth moments differ, so the two minimal polynomials over $\mathbb Q_7$ reduce to powers of distinct linear polynomials. They are comaximal over $\mathbb Z_7$ by the unit resultant. The Chinese remainder theorem gives both factors at once.

For $B_\chi$ with trivial tame component write

$$
F(X)F(X^{-1})=G(X+X^{-1}).
$$

The symmetric Laurent polynomial is a polynomial in the indicated sum by the elementary recurrence for $X^j+X^{-j}$. Expanding at $X=1$ gives

$$
G'(2)\equiv M_{0,s}M_{2,s}-M_{1,s}^2\pmod7.
$$

At level two the right side is $4-9\ne0$ modulo seven. Since $\xi+\xi^{-1}-2=(\xi-1)^2/\xi$ is a uniformizer in the real subfield completion, this proves the second equality there.

With the cubic tame component the real subfield has just one prime above seven and its completion is $\mathbb Q_7(\xi)$. Indeed complex conjugation exchanges the two primes of $K$, and the degree of $K^+$ is $\varphi(7^r)$. In the first embedding the product is $F_{\theta,s}(X)F_{\theta^{-1},s}(X^{-1})$ at $X=\xi$. Its derivative at one reduces at level two to $5\cdot1-4\cdot2\ne0$. At higher levels both derivative tests scale by $(-2)^{2(s-2)}$. This proves both local ring equalities, which imply the corresponding global field generation by dimension.

## All positive powers

The Fricke involution of level eleven acts on $\omega_f$ by $-1$, since $h_0\ne0$ and it reverses the path from zero to infinity. For $u=7^s$ and a unit $a$ modulo $u$, choose integers $b,t$ with $ut+11ab=1$. The matrix with rows $(u,-a),(11b,t)$ belongs to $\Gamma_0(11)$ and sends $a/u$ to zero. Following it by Fricke sends the path from $a/u$ to infinity to the path from infinity to $-b/u$. Thus $J_f(a/u)=J_f(-b/u)$, with $-b\equiv-(11a)^{-1}\bmod u$. Substitution in the finite sum gives

$$
A_\chi=\chi(11)\overline{A_\chi}.
$$

Here evenness removes the minus sign. The order of $\chi(11)$ is $m$ because $11$ has order three modulo seven and $11^6\equiv15\bmod49$, giving full principal-unit order by binomial expansion. All conjugates of $B_\chi$ are strictly positive, so taking positive integral powers preserves their distinctness. Every subfield of the abelian extension $K$ is stable under conjugation. Thus $\mathbb Q(A_\chi^j)$ contains $\mathbb Q(B_\chi^j)=K^+$ and is real precisely when $m\mid j$. This proves the theorem.

## Period interpretation and context

For the weight-two motive the denominator at one is represented by the positive real period. Indeed take an ordered Betti basis of signs $+,-$ and a de Rham basis ending in $\omega_f$. If the comparison has top row $(a,b)$, its determinant is $(2\pi i)^{-1}$ up to a rational unit by the polarization. The first coordinate of the inverse comparison on the holomorphic differential is minus $b$ divided by this determinant, giving the asserted period. The even Artin twist contributes $1/\tau(\bar\chi)$ by evaluating the cyclotomic de Rham vector $\sum_a\bar\chi(a)\zeta_{7^s}^a$ in the embeddings. Thus the theorem concerns individual normalized Deligne values, with an explicitly fixed rational scaling.

For the modular-symbol setting see [Pollack and Weston, *Mazur–Tate elements of non-ordinary modular forms*](https://arxiv.org/abs/0906.1741). For a much broader asymptotic field-generation result see [Blomer, Burungale, Michel and Min, Theorem 1.3](https://arxiv.org/pdf/2503.15040), concerning absolute squares and adjoining $\mu_p$. The present calculation fixes the form and prime, includes both tame alternatives and every positive wild level, and determines the local integer algebras and the fields of all powers. It makes no universal claim about primes or modular forms.
