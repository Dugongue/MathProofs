# An integral basis and ring presentation for all multiple zeta values

Let $L$ be the $\mathbb Z$-span of the convergent numerical multiple zeta values, with $1$ included. Write $t=\zeta(2)$ and define
$$
q_p(m)=\left\lfloor\frac{m}{p-1}\right\rfloor,\qquad
H_n=24^{-n}\prod_p p^{q_p(2n)+v_p(q_p(2n)!)} .
$$
Let $T=\bigoplus_{n\ge0}\mathbb Z\,t^n/H_n$. Let $g_m$ be given by
$$
\prod_{m\ge3}(1-u^m)^{-g_m}=\frac{1-u^2}{1-u^2-u^3}.
$$

**Conditional written theorem.** There are homogeneous elements $z_{m,j}\in L$ of weight $m$, for $m\ge3$ and $1\le j\le g_m$, such that a $\mathbb Z$-basis of $L$ is given by
$$
\boxed{\displaystyle
\frac{t^n}{H_n}\prod_{m,j}\frac{z_{m,j}^{\,a_{m,j}}}{a_{m,j}!}}
$$
with $n\ge0$ and arbitrary finitely supported nonnegative exponents. In particular
$$
L\simeq T\otimes_{\mathbb Z}
\Gamma_{\mathbb Z}\bigl(z_{m,j}\bigr)
$$
as graded rings, where $\Gamma$ denotes a free divided power algebra. The generators can be computed in any finite range as integral linear combinations of multiple zeta values. The same choice works at every prime.

The input assumptions are the [numerical Hoffman basis theorem across weights](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/build/main.tex#L121-L156) in OpenAI's December 12 manuscript and [Hirose's confluence reduction, Theorem 4](https://arxiv.org/pdf/2610.23719#page=2). We use the [integral Tate line and optimal even associator](../OptimalAssociatorDenominators/README.md) and [bounded lifting algorithm](../LiftingBoundedAssociatorTruncations/README.md). The first gives $T=L\cap\mathbb Q[t]$ and positive integers $H_n$.

## A polynomial family of associators

Use two noncommuting letters $x,y$. In each weight $m\ge3$ choose a $\mathbb Z$-basis $e_{m,j}$ of the lattice
$$
\Lambda_m=\mathfrak{grt}_{1,m}(\mathbb Q)\cap\mathbb Z\langle x,y\rangle_m
$$
in the graded Grothendieck–Teichmüller Lie algebra. Temporarily denote its rank by $r_m$. This lattice is saturated, so there are integral linear forms in the word coefficients which extract the coordinates of its basis. Indeed any basis of a saturated subgroup of a finite free abelian group extends to a basis.

Choose a rational even parameter-one associator $\Phi_0$ with denominator in degree $2n$ dividing $24^nH_n$. Introduce formal variables $s$ of weight two and $Z_{m,j}$ of weight $m$. Start with
$$
\Phi_0(\mu x,\mu y),\qquad \mu^2=-24s.
$$
Its coefficients are polynomials in $s$ by evenness. In order of increasing weight, with a fixed order inside each weight, act successively by the individual elements
$$
\exp_{\rm GRT}(Z_{m,j}e_{m,j}).
$$
Use the action $g\cdot\Phi=\Phi(gxg^{-1},y)g$ in [Alekseev, Podkopaeva and Ševera](https://arxiv.org/pdf/1002.2331#page=5). It applies at every nonzero parameter by scaling the two variables. This defines a series $F$ whose degree-$m$ word coefficients are weighted homogeneous polynomials in $\mathbb Q[s,Z]$, since only finitely many actions affect any degree. Its coefficient of $xy$ is $-s$.

Write $T_s$ for the copy of $T$ in $\mathbb Q[s]$ and put
$$
C=T_s\otimes_{\mathbb Z}\Gamma_{\mathbb Z}(Z_{m,j})
\ \subset\ \mathbb Q[s,Z].
$$
Every coefficient of $F$ belongs to $C$. This holds initially by the denominator bound. In the group exponential for a single integral $e$ the term of order $a$ in its parameter $Z$ is an integral word polynomial times $Z^a/a!$, by the exponential recursion in [Proposition 4.1 of the same paper](https://arxiv.org/pdf/1002.2331#page=9). The action uses only multiplication, substitution and ordinary series inversion at constant term one, all integral operations. Using separate exponentials ensures a divided power of each variable individually.

## Identifying the numerical lattice

Send a convergent multiple zeta value $\zeta(k_1,\ldots,k_d)$ in increasing summation convention to
$$
(-1)^d[x^{k_d-1}y\cdots x^{k_1-1}y]F.
$$
This defines a graded homomorphism $\theta:L\to C$. Indeed any rational linear relation among the admissible words follows from confluence relations by the two assumed results. These vanish for $F$ by [Furusho's pentagon theorem](https://www.math.nagoya-u.ac.jp/~furusho/paper/confluence.pdf#page=2), applied at nonzero parameter or in the fraction field adjoining $\mu$. Multiplication follows by shuffle. In particular $\theta(t)=s$.

To check injectivity, specialize $s=t$ and take $\mu=2\pi i$. The [Knizhnik–Zamolodchikov associator](https://www.math.nagoya-u.ac.jp/~furusho/paper/Durham2011-around.pdf#page=3) has this parameter. It is attained by specializing the $Z_{m,j}$ to complex values. Indeed, having matched all smaller degrees, the difference in degree $m$ belongs to $\mathfrak{grt}_{1,m}(\mathbb C)$ by the simply transitive action, as in the bounded lifting argument. Each exponential in degree $m$ adds its linear term there. The chosen basis therefore matches that difference exactly. The first two degrees already agree. This recursion realizes the whole associator. Evaluation of $\theta$ at this specialization is the original embedding of $L$ in $\mathbb C$, hence $\theta$ is injective.

## Integral surjectivity

First, every word coefficient of $F$ lies in the image, including the regularized coefficients. The single-letter coefficients vanish, so the same holds for pure powers by shuffle. To remove an initial run $y^a$ from a word $y^av$ with $v$ starting in $x$, shuffle the block $y^a$ with $v$. Its evaluation is zero. The given word occurs once and every other summand has fewer initial $y$'s. Induct on this number. Once the word starts in $x$, remove trailing runs of $x$ in the same way, shuffling a terminal block with the preceding word ending in $y$. This second reduction preserves the initial $x$. All operations use integers.

Second, the positive-weight part of $L$ is closed under divided powers. For a single admissible word, shuffling $a$ copies and dividing by $a!$ is integral because relabelling the copies acts freely on the interleavings without changing the output word. For a linear combination apply the multinomial formula. Thus the positive-weight part of $\theta(L)$ is also closed under divided powers.

We have $T_s\subset\theta(L)$ by the integral Tate line. Suppose all earlier variables and their divided powers belong to the image. In degree $m$ subtract from $F_m$ the component computed using only weights below $m$ in the action. Every coefficient of the latter belongs to the image by the preceding induction and the coefficient bound in $C$. The difference is exactly
$$
\sum_{j=1}^{r_m} Z_{m,j} e_{m,j}.
$$
Apply the integral coordinate forms of the saturated lattice. This gives each $Z_{m,j}$ in the image, and divided power closure gives every $Z_{m,j}^a/a!$. Induction proves surjectivity.

The ranks follow by comparing Hilbert series over $\mathbb Q$. The Hoffman basis has series $1/(1-u^2-u^3)$. The factor $T_s$ contributes $1/(1-u^2)$ and the others contribute $\prod_{m\ge3}(1-u^m)^{-r_m}$. The exponents are determined successively, giving $r_m=g_m$. Taking $z_{m,j}=\theta^{-1}(Z_{m,j})$ proves the basis formula.

All constructions through a finite degree are effective. The homogeneous Lie equations are rational linear systems, and their integral kernels and coordinate forms follow by Smith reduction. Use the bounded lifting algorithm for $\Phi_0$, the shuffle formulas for divided powers, and the Bézout construction in the Tate line argument for $t^n/H_n$. The surjectivity induction then produces the stated integral combinations.

## Reduction at every prime

There is a simple distinction between the small primes and the others. Over $\mathbb Z_{(p)}$, when $p=2,3$, the Tate factor is $\Gamma(t)$ because $v_p(H_n)=v_p(n!)$. When $p\ge5$, put $h=(p-1)/2$ and $w=t^h/p$. The Tate factor over $R=\mathbb Z_{(p)}$ is
$$
\Gamma_R(w)[t]/(t^h-pw).
$$
Indeed for $n=kh+r$ with $0\le r<h$ the basis element $t^r w^k/k!$ is $t^n/(p^k k!)$, with precisely the required local denominator. Since the relation is monic in $t$, these elements are a basis.

For any divided power variable $v$, reduction modulo $p$ gives a tensor product of truncated polynomial rings on $v^{p^i}/(p^i!)$ for $i\ge0$, each truncated at exponent $p$. To see this, the product for the base-$p$ digits of any exponent is a unit multiple of its divided power by Legendre's formula, and raising a digit generator to the $p$th power introduces a factor $p$. Consequently $L/pL$ has exactly these independent truncated factors for every $z_{m,j}$ and for the Tate variable $t$ at $p=2,3$ or $w$ at $p\ge5$. At $p\ge5$ there is one further factor $\mathbb F_p[t]/(t^h)$. In particular the nilpotence index of the image of $\zeta(2)$ is exactly $(p-1)/2$ there.
