# Recovering the Tate parameter in the pure ring of integral multiple zeta values

Let $A$ be the integral span of all convergent numerical multiple zeta values, including $1$, and put $t=\zeta(2)$.

**Conditional written theorem.** In the language of rings with no named zeta values or weight grading, the pair $\{t,-t\}$ is first-order definable. The model-theoretic algebraic and definable closures of the empty set in $A$ are
$$
\operatorname{acl}_A(\varnothing)=A\cap\mathbb Q[t],
\qquad
\operatorname{dcl}_A(\varnothing)=A\cap\mathbb Q[t^2].
$$
Both subrings are themselves parameter-free definable. The integers have a parameter-free existential definition.

Assume the [numerical Hoffman basis theorem](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/build/main.tex#L121-L156) of OpenAI's December 12 manuscript and [Hirose's Theorem 4](https://arxiv.org/pdf/2610.23719#page=2). The structural input is the [integral multiple zeta algebra presentation](../IntegralMultipleZetaAlgebra/README.md). In particular
$$
B=A\otimes\mathbb Q=\mathbb Q[t,z_1,z_2,\ldots],\quad A\cap\mathbb Q=\mathbb Z.
$$
For every prime $p\ge5$ put $h=(p-1)/2$. The presentation gives
$$
A/pA=\mathbb F_p[t,u_1,u_2,\ldots]/(t^h,u_1^p,u_2^p,\ldots)
$$
where the $z_i$ occur among the $u_j$. Thus the variable $t$ has a different nilpotence index. We will use the size of its annihilator to distinguish it from higher-order elements.

## An exact annihilator test

Let $S$ denote the displayed ring in characteristic $p$. Suppose $a\in S$ satisfies
$$
a^h=0,\qquad \operatorname{ann}(a)=(a^{h-1}).
$$
Then its linear part is a **nonzero** multiple of $t$.

It suffices to use finitely many variables containing the support of $a$. The annihilator equality descends by setting the others to zero. There is no constant term, and each linear $u_i$ coefficient is zero by projecting $a^h$ to the single variable $u_i$ and using $h<p$. Suppose also that the linear $t$ coefficient vanishes. Lift $a$ to a polynomial $f$ in the maximal ideal squared of
$$
P=\mathbb F_p[t,u_1,\ldots,u_d]_{(t,u_1,\ldots,u_d)}
$$
and set $J=(t^h,u_1^p,\ldots,u_d^p)$. Then $f^h\in\mathfrak m_P J$. Indeed there is no pure $t^h$ term by total degree. On each $u_i$ axis even a quadratic leading term is impossible because $2h=p-1<p$. Thus there is no pure $u_i^p$ term either, since $3h>p$ for $p\ge5$. This proves the inclusion by the monomial generators of $J$.

Here is a homological contradiction, included to handle arbitrarily many variables uniformly. Write $f^h=\sum_j q_j b_j$ for the displayed generators $b_j$ of $J$ and $q_j\in\mathfrak m_P$. The Koszul complex $K$ over $P$ on the sequence $(b_j,f)$ has homology only in degrees zero and one. Indeed the $b_j$ form a regular sequence, so after resolving $P/J$ this is the two-term complex of multiplication by $a$ on $S=P/J$. Its zeroth homology is $C=S/(a)$ and its first homology is free of rank one over $C$ on $a^{h-1}$. The latter assertion follows from the annihilator hypothesis and finite dimension, since the surjection $C\to\operatorname{ann}(a)$ is between spaces of equal dimension. A representing cycle in $K$ is
$$
v=f^{h-1}e_f-\sum_j q_j e_j .
$$
All its coefficients belong to $\mathfrak m_P$.

Adjoin a degree-two divided power variable $W$ to $K$, with differential $dW^{[j]}=vW^{[j-1]}$ for $j\ge1$. This is a complex since $dv=v^2=0$. Filtering by divided power index first gives copies of $H(K)$, and the next differential pairs the degree-zero copy at each positive index isomorphically with the degree-one copy at the preceding index. Only $C$ in degree zero survives. The filtration is finite in every total degree. Thus we have a free resolution of $C$ with all differentials in the maximal ideal and nonzero terms in arbitrarily high degrees. Tensoring with the residue field contradicts the finite Koszul resolution of that field over $P$. This completes the test.

## A uniform formula for the varying powers

The following existential condition on $b\in A$ defines $\mathbb Z$.
$$
\exists X,Y,c_1,\ldots,c_4\quad
X^2-2Y^2=1,\qquad X^2-b^2=\sum_{i=1}^4 c_i^2 .
$$
Over the polynomial ring with coefficients in $\mathbb Q(\sqrt2)$ the factors $X\pm\sqrt2Y$ are units, so $X,Y$ are integers. Evaluating the second identity on arbitrary real tuples bounds the polynomial $b$ by $|X|$, hence $b$ is an integer. Conversely take an arbitrarily large positive Pell solution and apply the four-square theorem. Thus primes and integer order are definable, and $B$ is interpreted as fractions with nonzero integer denominators.

For a nonconstant candidate $x\in A$ and an integer prime $p\ge5$, put $s=1+x$. Define $Y$ by
$$
\exists X\quad X^2-(s^2-1)Y^2=1,\qquad x\mid Y-p .
$$
This defines precisely $Y=U_{p-1}(s)$ for the Chebyshev polynomial of the second kind. To check this, work in $B$ and use ordinary total degree. If $Y\ne0$, choose the sign of $X$ to match the leading part of $sY$. Then
$$
(X-sY)(X+sY)=1-Y^2
$$
implies that $X-sY$ has smaller degree than $Y$ or is zero. Multiplying $X+Y\sqrt{s^2-1}$ by the inverse of $s+\sqrt{s^2-1}$ gives a solution with smaller second coefficient degree. Inducting back from $Y=0$ gives exactly the signed powers of the fundamental solution, allowing negative powers because changing the sign of $X$ replaces a norm-one element by the negative of its inverse. Their second coefficients specialize at $s=1$ to the signed exponents. The congruence therefore selects $U_{p-1}(s)$ uniquely, since a nonconstant polynomial cannot divide a nonzero constant. This coefficient is in $\mathbb Z[s]$ and satisfies the required congruence already in $A$.

Define $V$ by $xV=Y-p$. Modulo $p$ the binomial expansion of the fundamental solution to exponent $p$ gives
$$
U_{p-1}(s)\equiv(s^2-1)^h,\qquad V\equiv x^{h-1}(2+x)^h.
$$
The second identity follows by polynomial division **before** evaluation in $A/pA$. In particular no cancellation by a possible zero divisor in this quotient is required.

Test that $2+x$ is a unit modulo $p$, that $xV=0$ modulo $p$, and that every $b$ with $xb=0$ modulo $p$ is a multiple of $V$ modulo $p$. Each test is a fixed ring formula. Together they give the two hypotheses of the annihilator test on the image of $x$. The element $t$ and its negative pass for every such prime.

## Recovering the pair and the two closures

Require that $x$ pass these tests at every prime $p\ge5$, that $x$ be irreducible in the interpreted ring $B$, and that no integer prime divide $x$ in $A$. These are parameter-free conditions. Both signs of $t$ meet them by the integral basis.

To prove the converse write $x$ as a rational polynomial in $t$ and finitely many $z_i$. For all sufficiently large primes its reduction is the ordinary polynomial with coefficients reduced modulo $p$, with exponents smaller than the truncation bounds. The annihilator test therefore implies that the constant term of $x$ is zero and its linear part is $ct$ with $c\in\mathbb Q^\times$.

Suppose $x$ has some term without $t$, and choose such a monomial $z^\alpha$ of smallest total degree with nonzero coefficient $d$. For every sufficiently large prime the coefficient of $t^{h-1}z^\alpha$ in $x^h$ is
$$
h c^{h-1}d.
$$
Indeed one factor must have no $t$, and minimality uses up the full $z$ degree in this one factor. The remaining factors must all supply their linear $t$ terms. This coefficient is nonzero modulo large $p$ and the monomial survives the truncation, contradicting $x^h=0$. Thus $t$ divides $x$ in $B$. Irreducibility makes $x$ a rational multiple of $t$, and the integral basis and primitivity give $x=\pm t$.

Now $a\in A$ belongs to $\mathbb Q[t]$ exactly when for one choice of $x$ in this pair and every rational $q$ there is a rational $c$ with $x-q$ dividing $a-c$ in $B$. Indeed infinitely many specializations to constants force every coefficient of a nonconstant $z$ monomial to vanish. Requiring the same $c$ also at $-q$ defines the even subring. Each individual rational polynomial in $t$ lying in $A$ belongs to a parameter-free definable finite set by the two choices of sign. Every even one is individually definable.

Finally the involution $t\mapsto-t$ fixing the $z_i$ preserves $A$ by its basis. Any polynomial involving $z_i$ nontrivially has infinitely many images under $z_i\mapsto z_i+kt$ for $k\in\mathbb Z$, fixing the other variables. These maps and their inverses preserve $A$ by the divided power law, since $t^j/j!\in A$ for every $j$. A parameter-free finite definable set is invariant under every automorphism. This proves both closure claims.
