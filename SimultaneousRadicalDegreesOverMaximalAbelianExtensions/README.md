# One specialization bound for every radical degree over the maximal abelian extension

**Conditional written theorem.** Assume [OpenAI's effective truncated Vojta inequality, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex). Let $K$ be a number field, $w_1,\ldots,w_r$ multiplicatively independent elements of $K^\times$, and $F_1,\ldots,F_s$ nonzero rational functions over $K$ on the split torus of dimension $r$. Put $a_j(t)=F_j(w^t)$ for positive integers $t$ and $B=K^{\rm ab}$, the maximal abelian extension. Let $h$ count the roots of unity in $K$.

There are an effectively computable threshold and a rectangular **integer matrix pencil** $M(t)=M_0+tM_1$ with $s$ columns such that beyond the threshold all values exist and are nonzero, and simultaneously for every $m\ge1$ and $e\in\mathbb Z^s$,

$$
\prod_j a_j(t)^{e_j}\in (B^\times)^m
\quad\Longleftrightarrow\quad M(t)e\equiv0\pmod{m/\gcd(m,h)}.
$$

The same matrix detects relations up to roots of unity by $M(t)e=0$. In particular, writing $q=m/\gcd(m,h)$ and $d_1(t),\ldots,d_b(t)$ for the nonzero Smith entries of $M(t)$, we get

$$
[B(a_1(t)^{1/m},\ldots,a_s(t)^{1/m}):B]
=\prod_{i=1}^b \frac{q}{\gcd(q,d_i(t))}.
$$

The threshold is independent even of the prime divisors of $m$. The computation after specialization uses the small pencil, with no factorization of any recurrence value. For fixed $m$ the entire relation test modulo powers is eventually periodic with period dividing $q$. The rank up to torsion is eventually constant by taking minors. Ratios of simple recurrences with roots in $K$ fit on finitely many progressions after killing torsion in the group of roots and separating identically zero expressions.

## A descent calculation

For $x\in K^\times$, one has
$$
x\in (B^\times)^m
\quad\Longleftrightarrow\quad
[x]\in q\,(K^\times/\mu(K)).
$$
Here brackets denote the class modulo roots of unity, written additively. For sufficiency write $x=\zeta y^q$. All roots of unity lie in $B$, and with $g=\gcd(m,h)$ the field $K$ contains the $g$th roots of unity. Thus adjoining a $g$th root of $y$ is abelian over $K$.

Conversely take $\alpha\in B$ with $\alpha^m=x$. For $\sigma\in\operatorname{Gal}(B/K)$ write $c_\sigma=\sigma(\alpha)/\alpha\in\mu_m$ and let $u_\sigma$ be an integer lifting its cyclotomic action on $\mu_m$. Commutativity gives
$$
c_\sigma^{u_\tau-1}=c_\tau^{u_\sigma-1}.
$$
Consequently $\alpha^{u_\tau-1}/c_\tau$ is fixed by every $\sigma$. Raising to $m$ shows $x^{u_\tau-1}\in(K^\times)^m$. The gcd of $m$ and the integers $u_\tau-1$ is exactly $g$, since it counts the fixed roots in $\mu_m$. Bézout gives $x^g\in(K^\times)^m$. Cancel $g$ in the torsion-free quotient to conclude.

## Independent valuations after specialization

Factor in the Laurent polynomial ring over $K$,
$$
F_j=c_j X^{v_j}\prod_{i=1}^k P_i^{A_{ij}},
$$
taking distinct nonassociate nonunit irreducibles. They are geometrically squarefree and pairwise without common geometric factors, by characteristic zero and Galois descent. Let $S$ contain all infinite places and the supports of the $c_j,w_i$ and nonzero coefficients. In a basis for the free part of the $S$-units write $C(t)$ for the matrix of columns representing $c_j(w^{v_j})^t$. This is affine in $t$. Stack $A$ over $C(t)$ to obtain $M(t)$.

By [the simple prime divisor estimate, §2](../SimplePrimeDivisorsAndEffectiveHadamardQuotients/), after an effective threshold each $P_i(w^t)$ has a prime outside $S$ of order one where all other factors have order zero. Indeed every $P_i$ has at least two monomials, so its slope is positive. One can compute a strict positive rational lower bound by approximating its height. All factors are then nonzero. The empty list needs no estimate.

If the class of the product is divisible by $q$ modulo torsion, these valuations force $Ae\equiv0\bmod q$. Remove the resulting $q$th powers. The remaining product is an $S$-unit, and a $q$th root up to torsion in $K$ must itself be an $S$-unit by valuations outside $S$. Thus $C(t)e\equiv0\bmod q$. Both steps reverse. The identical argument with zero in place of divisibility gives the torsion claim. Now apply descent and the [Kummer pairing, §7.3](https://websites.math.leidenuniv.nl/algebra/localfields.pdf#page=56) over $B$. The degree equals the size of the image of the pencil modulo $q$, which gives the displayed formula by Smith reduction.

## Example with a moving obstruction

For $K=\mathbb Q$ take $a_1=2^t-1$ and $a_2=2^t(2^t-1)$. The two rows are $(1,1)$ and $(0,t)$, so for every sufficiently large $t$ the degree over $\mathbb Q^{\rm ab}$ is $q^2/\gcd(q,t)$ with $q=m/\gcd(m,2)$. In particular the varying modulus $m=2t$ gives degree exactly $t$, whereas $m=2(t+1)$ gives $(t+1)^2$. No uniform maximal-degree conclusion would distinguish these two neighboring choices.
