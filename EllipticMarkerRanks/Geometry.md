# A Fourier sign criterion for central rank and positivity

Let $E/\mathbb Q$ have conductor $N$, root number $\epsilon$, and normalized weight-two newform $f(q)=\sum_{n\ge1}a_nq^n$. Write
$$
\Lambda(s)=(\sqrt N/2\pi)^s\Gamma(s)L(E,s),\qquad
F(t)=f(e^{-2\pi t/\sqrt N}).
$$
The modularity theorem and the Fricke involution give $F(1/t)=\epsilon t^2 F(t)$, and Mellin transformation gives
$$
\Lambda(1+z)=\int_1^\infty F(t)(t^z+\epsilon t^{-z})\,dt.
$$
These are the standard normalization and split integral used in the rank-three example of Buhler, Gross and Zagier. [Buhler, Gross and Zagier, §4, equations (10)–(11)](https://people.mpim-bonn.mpg.de/zagier/files/doi/10.2307/2007967/fulltext.pdf#page=6)

**Theorem.** Suppose $F$ has exactly $k$ sign changes for $1<t<\infty$, and put $r=2k$ if $\epsilon=1$ or $r=2k+1$ if $\epsilon=-1$. If the first $r$ Taylor coefficients of $\Lambda(1+z)$ vanish exactly, then the analytic rank is $r$. Moreover $\Lambda(1+z)/z^r$, extended at zero, is the bilateral Laplace transform of an even nonnegative continuous density that is strictly positive on a tail. In particular this quotient is positive and strictly log-convex on the real line, and its nonconstant even Taylor coefficients at zero are positive. It satisfies
$$
\left|\frac{\Lambda(1+iy)}{(iy)^r}\right|
<
\frac{\Lambda^{(r)}(1)}{r!}\qquad (y\in\mathbb R\setminus\{0\}).
$$

## Proof

Set $g(x)=e^x F(e^x)$ for $x\ge0$, and reflect by $g(-x)=\epsilon g(x)$ for $x>0$. When the root number is negative, the fixed point of the Fricke involution gives $F(1)=0$, so $g$ is continuous there as well. The split integral reads $\Lambda(1+z)=\int_{\mathbb R} e^{zx}g(x)\,dx$. The normalized first coefficient $a_1=1$ makes $g$ positive on its right tail. Reflection gives exactly $r$ sign changes. Fourier decay at the cusp and reflection give decay faster than any real exponential in both directions. The $r$ vanishing coefficients are precisely $\int_{\mathbb R} x^j g(x)\,dx=0$ for $0\le j<r$.

Let $H_0=g$, and set $H_j(x)=\int_x^\infty H_{j-1}(u)\,du$ for $1\le j\le r$. Iterating and using the vanishing moments gives
$$
H_j(x)=\frac{1}{(j-1)!}\int_x^\infty (u-x)^{j-1}g(u)\,du
=-\frac{1}{(j-1)!}\int_{-\infty}^x (u-x)^{j-1}g(u)\,du.
$$
The two formulas imply rapid decay at both ends for $j\le r$, so repeated integration by parts gives $\int H_j=(1/j!)\int x^j g(x)\,dx=0$ for $j<r$. Each $H_j$ is positive on its right tail, and none of these functions vanish on an open interval because $g$ is nonzero analytic on each open half-line and $H_j'=-H_{j-1}$.

For a nonzero continuous function with zero integral, exactly $s$ sign changes, and no interval of zeros, its tail integral has at most $s-1$ sign changes. On the first and last sign intervals the tail integral has fixed sign by writing it as either a tail integral or the negative initial integral. On every interior sign interval the tail integral is strictly monotone and can cross zero at most once. At a joining point where the original function changes sign, the tail integral has a local extremum and cannot cross zero. Applying this step successively shows that $H_r$ has no sign change. Its positive right tail therefore gives $H_r\ge0$.

Since $H_j'=-H_{j-1}$, integrating by parts with the exponential gives
$$
\Lambda(1+z)=z^r\int_{\mathbb R}e^{zx}H_r(x)\,dx.
$$
The two tail expressions and reflection give $H_r(-x)=(-1)^r\epsilon H_r(x)=H_r(x)$. For $r=0$ the same conclusions follow directly from the absence of sign changes in the even $g$. The integral at $z=0$ is strictly positive. Cauchy–Schwarz gives strict log-convexity on the real axis because the positive measure is not supported at one point. Every even moment is positive. Strictness in the imaginary-axis estimate follows from the triangle inequality, since $e^{iyx}$ is not constant on any interval where $H_r>0$.

## Exact applications

The following three curves satisfy the Fourier sign hypothesis with $k=1$.

| Curve | Model | Conductor | Root number | Exact vanishing used | Analytic and algebraic rank |
|---|---|---:|---:|---|---:|
| $E_{34}$ (18496.j3) | $y^2=x^3-1156x$ | 18496 | $+1$ | Tunnell count below | 2 |
| 389a1 | $y^2+y=x^3+x^2-2x$ | 389 | $+1$ | Positive algebraic rank and the rank-zero theorem | 2 |
| 5077a1 | $y^2+y=x^3-7x+6$ | 5077 | $-1$ | Buhler–Gross–Zagier's exact $L'(1)=0$ by a height gap | 3 |

The even squarefree congruent-number conductor formula is $N=16d^2$. The sign for $d=34\equiv2\bmod 8$ is positive. The 389 curve has positive sign and its algebraic rank 2 is already in Cremona's tables, as cited by Ribet and Stein. Kolyvagin–Logachev's rank-zero implication gives the exact central zero. Buhler, Gross and Zagier prove the algebraic rank 3 and give exact first-derivative vanishing in §4. Modularity of their curve was subsequently verified and also follows from modularity over $\mathbb Q$. The sign argument below independently proves strict positivity of the third derivative of the completed function. [Watkins et al., conductor formula](https://magma.maths.usyd.edu.au/~watkins/papers/RANK7.pdf#page=26), [Elkies and Rogers, congruent-number root signs](https://arxiv.org/abs/math/0208056), [Ribet and Stein, §26.1.3](https://wstein.org/books/ribet-stein/main.pdf#page=271), [Kolyvagin, rank-zero theorem](https://doi.org/10.1070/IM1989v032n03ABEH000779), [LMFDB 389a1](https://www.lmfdb.org/EllipticCurve/Q/389a1/), [Buhler, Gross and Zagier, pp. 478–479](https://people.mpim-bonn.mpg.de/zagier/files/doi/10.2307/2007967/fulltext.pdf#page=7), [Zagier, modularity note](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/E441579F469A627B45A2BD307EDF20B6/S0008439500009073a.pdf/modular-parametrizations-of-elliptic-curves.pdf#page=13)

For $E_{34}$, the even Tunnell counts reduce after division by two to the numbers of representations of 17 by $4u^2+v^2+32w^2$ and $4u^2+v^2+8w^2$. The first count is 4, from $(u,v,w)=(\pm2,\pm1,0)$. The second adds four triples $(0,\pm3,\pm1)$, giving 8. Tunnell's central-value formula therefore gives $L(E_{34},1)=0$. This use of the formula involves no conditional converse. [Tunnell, *A classical Diophantine problem and modular forms of weight 3/2*](https://sites.math.rutgers.edu/~zeilberg/EM22/JT1983.pdf)

For the algebraic rank of $E_{34}$, Monsky's even-case matrix bounds the pure 2-Selmer dimension by twice the number of odd primes dividing the squarefree even parameter. Here it is at most 2. The Kummer map to two copies of the squareclass group sends a nontorsion affine point to the classes of $x$ and $x-34$, using the derivative of the cubic in the zero coordinate for a 2-torsion point. Its kernel is $2E_{34}(\mathbb Q)$. The points $(-16,120),(-2,48),(0,0),(34,0)$ give respectively
$$
(-1,-2),\quad(-2,-1),\quad(-1,-34),\quad(34,2).
$$
In a relation, the second-coordinate valuation at 17 kills the coefficient of the third vector, and the first-coordinate valuation at 17 kills that of the fourth. The first-coordinate valuation at 2 and its sign then kill those of the second and first. Thus $E_{34}(\mathbb Q)/2E_{34}(\mathbb Q)$ has dimension at least four. Since $E_{34}[2](\mathbb Q)$ has dimension two, the algebraic rank is at least two, and equals two by the Selmer bound. The 2-Selmer exact sequence also gives $\Sha(E_{34}/\mathbb Q)[2]=0$, hence $\Sha(E_{34}/\mathbb Q)[2^\infty]=0$. The ranks agree with the recorded class. [Monsky, appendix to Heath-Brown II, even case](https://ora.ox.ac.uk/objects/uuid%3Ae494535c-67cd-4022-9042-f3e3f5363f78/files/m2c3a3a5b5a27021819e9f98078a124fc#page=41), [LMFDB isogeny class 18496.j](https://www.lmfdb.org/EllipticCurve/Q/18496/j/)

## Replaying the sign certificate

The accompanying Python file uses only integers. It gets $a_p$ by point counting at primes of good reduction, uses $a_p=0$ at the additive primes 2 and 17 for $E_{34}$, and uses the local Euler factors and multiplicativity to produce $a_n$ up to $1200$. The only multiplicative bad prime in range is 389 for 389a1, where counting the reduced nodal cubic gives the local coefficient. The program then verifies signed interval bounds for the Taylor polynomial $T(q)=\sum_{n=1}^{1200}a_n q^{n-1}$ and its derivative by outward-rounded Horner evaluation. Bounds in the following table are for the polynomials. Each tested margin is larger than $1/1000$.

| Curve | $q$-interval | Quantity | Certified bound after division by $10^{12}$ |
|---|---|---|---:|
| $E_{34}$ | $[0,.72]$ | $T$ | $\ge .127987922481$ |
| $E_{34}$ | $[.72,.75]$ | $T'$ | $\le-7.387815162777$ |
| $E_{34}$ | $[.75,.97]$ | $T$ | $\le-.127519265303$ |
| 389a1 | $[0,.37]$ | $T$ | $\ge .012505697797$ |
| 389a1 | $[.37,.40]$ | $T'$ | $\le-3.025916832785$ |
| 389a1 | $[.40,.76]$ | $T$ | $\le-.027429164271$ |
| 5077a1 | $[0,.33]$ | $T$ | $\ge .0133$ |
| 5077a1 | $[.33,.36]$ | $T'$ | $\le-3.544029093046$ |
| 5077a1 | $[.36,.90]$ | $T$ | $\le-.005705651812$ |
| 5077a1 | $[.90,.93]$ | $T'$ | $\ge6.148179278406$ |

For $G(q)=f(q)/q$, the Hasse bound and the Euler recurrence give $\lvert a_n\rvert\le d(n)\sqrt n\le n^2$. On $0\le q\le97/100$, both $\lvert G-T\rvert$ and $\lvert G'-T'\rvert$ are at most
$$
\sum_{n\ge1201} n^3(97/100)^{n-2}
<40\cdot1201^3(97/100)^{1199}<1/1000.
$$
The term ratio is at most $(1202/1201)^3(97/100)<39/40$, and the last inequality is an integer comparison. The signs verified for the polynomials therefore hold for the original series.

The map $q=e^{-2\pi t/\sqrt N}$ decreases strictly from $q_1=e^{-2\pi/\sqrt N}$ to zero for $t\ge1$. The elementary estimates $3<\pi<7/2$ and $1-a\le e^{-a}\le(1+a+a^2/2)^{-1}$ put $q_1$ in $(.75,.97)$, $(.40,.76)$, and $(.90,.93)$ for the three rows respectively. For 5077a1 the negative root number gives $G(q_1)=0$ by Fricke, so strict increase of $G$ on $[.90,.93]$ forces $G(q)<0$ for $.90\le q<q_1$. Thus each $G$ crosses from positive to negative exactly once in $0<q<q_1$, and the stated half-line criterion applies.

## A rank-four Artin transfer

Put $E_1:y^2=x^3-x$ and $K=\mathbb Q(i,\sqrt{34})$. Then
$$
\operatorname{ord}_{s=1}L(E_1/K,s)=\operatorname{rank}E_1(K)=4.
$$
The four quadratic characters of $\operatorname{Gal}(K/\mathbb Q)$ correspond to $d=1,-1,34,-34$. The quadratic twist of $E_1$ at $d$ has equation $y^2=x^3-d^2x$, so the $\pm d$ factors are isomorphic over $\mathbb Q$. Artin formalism gives $L(E_1/K,s)=L(E_1,s)^2 L(E_{34},s)^2$. The rational Mordell–Weil vector space has the same four character summands. Averaging a point with the character signs produces an exact character eigenpoint, and the quadratic twist isomorphism identifies such eigenpoints with rational points of that twist after tensoring with $\mathbb Q$. Thus its rank is the sum of the four rational ranks. [Artin formalism for elliptic curve $L$-functions, §3](https://academic.oup.com/imrn/article/2021/24/18411/5673238)

The level-32 newform of $E_1$ is $\eta(4\tau)^2\eta(8\tau)^2$. The Newman–Ligozat conditions give a cusp form of trivial character and weight two: the two congruence sums are 24, the character product is $4^2 8^2=32^2$, and all cusp orders are positive. Its leading term is $q$. The genus formula gives $\dim S_2(\Gamma_0(32))=1+48/12-8/2=1$, using zero elliptic points, index 48, and eight cusps. Modularity and the conductor formula identify this normalized form with that of $E_1$. The eta product is positive on the imaginary axis, so the Fricke fixed point gives positive root number and the split integral gives $L(E_1,1)>0$. Its algebraic rank is zero by the rank-zero theorem. The positive-density theorem applies with $r=0$. [Newman–Ligozat conditions](https://www.dk-compmath.jku.at/publications/refereed/2020-05-28ns#page=26)

With the product of the four rational completed normalizations, the centered completed $L$-function over $K$, divided by $z^4$, is the bilateral Laplace transform of the convolution of two copies of the nonnegative density for $E_1$ and two for $E_{34}$. This gives real-axis positivity for the divided completed function of the rank-four example.

## Scope

The rank equalities for the individual curves were already known. The result here is the Fourier sign criterion, the integer sign certificate, and the stronger positive-density factorization for the completed $L$-functions. The criterion takes exact central vanishing as input and supplies the matching upper bound and positivity. It proves the rank clause on the displayed rational examples and on the biquadratic base change. The leading-coefficient formula involving the regulator and the Shafarevich–Tate group is outside that claim.

Unconditional constructions of infinitely many analytic-rank-at-least-two twists predate these tests. The infinitude question for analytic rank exactly two is separate. Naccarato's 2026 Theorem 1.2 gives infinitely many analytic-rank-$2$-or-$4$ twists under GRH, and Zywina's infinitude theorem for rank two is about algebraic rank. The present finite certificates and sign theorem do not give a uniform sign-count bound in a twist family. [Gouvêa and Mazur, *The square-free sieve and the rank of elliptic curves*](https://doi.org/10.1090/S0894-0347-1991-1080648-7), [Naccarato, *On elliptic curves with prescribed analytic rank at least 2*](https://arxiv.org/html/2611.21447v1), [Zywina, *There are infinitely many elliptic curves over the rationals of rank 2*](https://pi.math.cornell.edu/~zywina/papers/Rank2.pdf)


[Reproducible certificates](Verification.md).
