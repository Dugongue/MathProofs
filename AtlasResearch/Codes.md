# A two-root polynomial test for trifferent codes

Let $T(n)$ denote the maximum size of a ternary code in which each triple of distinct words takes all three symbols at some coordinate.

**Theorem.** For all positive integers $n$,

$$
T(n)\le 130000(3/2)^n\exp(-1.03\cdot10^{-6}n).
$$

For $n\ge 400000000$ the factor $130000\exp(-1.03\cdot10^{-6}n)$ can be replaced by $\exp(-10^{-6}n)$.

**Scope.** This is a quantitative upper bound. The exact growth rate remains open. [Girardi, Della Fiore, Lami and Dalai](https://arxiv.org/pdf/2612.20309v1) prove the strict inequality and an exponential saving of $10^{-10}$ in Theorem 2. Their footnote 1 announces a stronger saving of $0.000042831$ without proof. The estimate here improves the former and falls short of the latter. The gap to the constructions of [Bhandari and Khetan](https://arxiv.org/abs/2611.33212) remains large.

The argument uses the distance tilt and polynomial of Girardi and coauthors, abbreviated GDLL, and the weighted projection estimate from [Cinna Davis's project, 14 December 2026](https://itsdavis.com/solved-conjectures/results/trifference/moment/), credited there to OpenAI Codex. That estimate builds on an incidence argument of [Mergen](https://doi.org/10.5281/zenodo.25173676). We include the proofs needed below. The new step is a polynomial whose derivative has two distinct positive roots, with separate estimates for the two diagonal tails and a chord estimate for the signed part. The second root reduces the cost of the upper tail without changing the sign of the test.

## The two estimates

Fix a code $C$ of size $M>0$, write $q=3/2$, $\mu=Mq^{-n}$ and let $d$ denote Hamming distance. Logs without subscripts are natural. Put $N=10^6$, $h=126/N$, $E=e^h$ and $L=(9/2)^{1/4}$. For letters $a,b$ set $\eta_{ab}=0$ for $a=b$, $1$ for $b=a+1$ modulo three and $-1$ otherwise. Use GDLL's polynomial

$$
P(s)=\frac1M\sum_{x\in C}\sum_{S\subseteq[n]}s^{|S|}
\left(\sum_{y\ne x} 2^{-d(x,y)}e^{h(d(x,y)-n/2)}
\prod_{i\in S}\eta_{x_i y_i}\right)^2.
$$

Let $D$ collect the terms with equal inner words after expansion and $F=P-D$. Both $P$ and $D$ have nonnegative coefficients. At $s=1$ every off-diagonal product has a zero factor at a rainbow coordinate, so $F(1)=0$.

For $1/2\le t\le 1$ we have

$$
\mu(1/2+t)^n\le M^{-1}\sum_{x,y} t^{d(x,y)}\le 2(1/2+t)^n.
$$

For the lower bound the matrix on all words with entries $t^{d(x,y)}$ is positive semidefinite by tensoring. Its constant eigenvector has eigenvalue $(1+2t)^n$. For the upper bound first note $M\le 2q^n$ by forbidding a uniform random letter independently in each coordinate. At most two words survive. Now independently keep each coordinate free with probability $2t-1$ and forbid a random letter elsewhere. With $j$ free coordinates and $m$ survivors, $m\le 2q^j$. Indeed if $m\ge3$ the projection onto free positions is injective and trifferent. Conditionally on the free positions the mean survivor count is $Mq^{j-n}$. Taking expectations in $q^{n-j}m^2\le 2q^j q^{n-j}m$ gives the desired upper bound since each distinct-letter position in a pair contributes the average factor $t$ on the left.

The lower bound at $t=E/2$ and the square of the mean give

$$
\mu\le \sqrt{P(0)}+e^{-hn/2},
$$

since $(1+E)/(2\sqrt E)\ge 1$. The diagonal is

$$
D(e^v)=\frac{e^{-hn}}M\sum_{x\ne y}
\left(\frac{E^2(1+e^v)}4\right)^{d(x,y)}.
$$

Thus with $c=0.25413$,

$$
e^{-cnv}D(e^v)\le 2\exp\left(\frac nN A(v)\right),\qquad
A(v)=N\left[\log\left(\frac12+\frac{E^2(1+e^v)}4\right)-h-cv\right]
$$

whenever $E^2(1+e^v)/4$ is in $[1/2,1]$.

For $p=(e^v-1)/2$ in $[0,1]$ the other estimate is

$$
e^{-cnv}|F(e^v)|\le5\exp\left(\frac nN G(v)\right),\qquad
G(v)=N\left[\log\left((1-p)E+pK\right)-cv\right],
\quad K=L(4E-E^{-1})/3.
$$

This is the weighted projection estimate of the Davis project, equation (6). A derivation appears below.

## A filter with two roots in its derivative

Take $n=Nk$, where $k$ is a positive integer. Set $r=0.373$ and

$$
Q(z)=\int_z^1 t^{126k}(1-t)^{198k-1}(1-rt)^{136k}\,dt,
\qquad z_j=\exp(126(j/n-c)).
$$

The integrand changes sign at $1$ and keeps its sign at $1/r$. Hence $Q(z)\ge0$ for $z\ge0$. In particular

$$
P(0)Q(z_0)\le\sum_{j=0}^n [s^j]P(s)\,Q(z_j).
$$

On $[0.348,0.34801]$, which lies inside $[z_0,1]$, the integrand is at least $\exp(-236.6k)$ by bounding its three factors separately. Thus $Q(z_0)\ge10^{-5}\exp(-236.6k)$.

**Lower tail.** For $0<z\le1$,

$$
z^{503k/126}Q(z)\le11\exp(-240.76 k).
$$

Inside the integral replace $z^{503k/126}$ by $t^{503k/126}$. The resulting integrand equals $\exp(k f(t))/(1-t)$ with

$$
f(t)=(126+503/126)\log t+198\log(1-t)+136\log(1-rt).
$$

Its exponent satisfies $f(t)<-240.76$ for $0<t<1$. Use this on $[0,0.9]$. On $[0.9,1]$ integrate simply $(1-t)^{198k-1}$, giving at most $10^{-198k}/(198k)$. Since $z_j^{-503k/126}=\exp((-503/N)(j-cn))$, the diagonal contribution for $z_j\le1$ is bounded by

$$
22\exp(k[A(-503/N)-240.76])\le22\exp(-238.66k).
$$

**Upper tail.** For $z>1$,

$$
z^{-560k}Q(z)\le10002\exp(-423k).
$$

Reverse the integral and replace $z^{-560k}$ by $t^{-560k}$. Setting $y=1/t$ bounds the result by the integral on $(0,1)$ of $\exp(k g(y))/(y(1-y))$, with

$$
g(y)=100\log y+198\log(1-y)+136\log|y-r|.
$$

At $r$ the integrand is interpreted as zero. Both local maxima of $g$ are below $-423$. On $[0.01,0.99]$ use this estimate and bound the denominator's reciprocal by $10000$. At the two ends integrate $y^{100k-1}$ and $(1-y)^{198k-1}$, respectively. Thus the upper diagonal contribution is bounded by

$$
20004\exp(k[A(70560/N)-423])\le20004\exp(-239k).
$$

**Signed part.** Write $Q(z)=\sum_\ell q_\ell z^\ell$. The constant term contributes $q_0 F(1)=0$. Every other exponent has the form $\ell=126k+1+i$ with $0\le i\le334k-1$. For each such monomial the signed sum over $j$ equals

$$
q_\ell e^{-cnv} F(e^v),\qquad v=126\ell/n.
$$

The function $G$ is convex since the logarithm in its definition is that of a positive linear combination of $1$ and $e^v$. Its endpoint bounds at $15876/N$ and $57960/N$ imply by the chord inequality

$$
kG(126\ell/n)\le -261.8k-2.425(\ell-126k).
$$

With $w=e^{-2.425}$, the absolute values of coefficients of the derivative yield

$$
\sum_{\ell>0}|q_\ell|w^{\ell-126k}
\le(1+w)^{198k}(1+rw)^{136k}\le e^{21.3k}.
$$

Indeed integrating divides each coefficient by $\ell$ and adds one to the exponent. The total absolute signed contribution is at most $5\exp(-240.5k)$.

Combining the three bounds gives

$$
P(0)\le 10^5(22+20004+5)\exp(-2.06k),
\qquad \mu\le45001\exp(-1.03k).
$$

For arbitrary $n$, let $k=\lfloor n/N\rfloor$. When $k\ge1$ forbid a random letter at each of the last $n-Nk$ positions. The survivors number at most $T(Nk)$ since $T(Nk)\ge2$ and projections are injective whenever there are at least three survivors. Taking expectations gives $\mu\le T(Nk)q^{-Nk}$. The bound follows from $45001e^{1.03}<130000$. For $k=0$ the elementary box bound suffices. Finally $e^{12}>130000$ gives the large-length version.

## Numerical certificate

All decimals used in the inequalities are rational. The auxiliary Python file checks them by rational arithmetic. The only interior maxima requiring location are as follows.

| Function | Interval containing the maximizer | Upper bound |
| --- | --- | --- |
| $f$ | $(0.355475,0.355476)$ | $-240.76$ |
| $g$ on $(0,r)$ | $(0.127893,0.127894)$ | $-423$ |
| $g$ on $(r,1)$ | $(0.672000,0.672001)$ | $-423$ |

Each function is strictly concave on its indicated interval of definition. Check the derivative signs at the listed endpoints and bound each log separately over the bracket. The other estimates are

$$
\begin{aligned}
A(-503/N)&<2.10,& A(70560/N)&<184,\\
G(15876/N)&<-261.8,& G(57960/N)&<-261.8-334(2.425),\\
198\log(1+w)+136\log(1+rw)&<21.3 .
\end{aligned}
$$

For reproduction, $L<1.45647532$. Bound exponentials on $[0,3]$ by the Taylor sum through degree $40$ and twice the next term for the error. Take reciprocals for negative arguments. For logarithms use the series in $u=(x-1)/(x+1)$ through the power $239$ with absolute error at most $2|u|^{241}/(241(1-u^2))$.

## Proof of the weighted projection estimate

We give the argument of the Davis project for completeness. Encode the alphabet by the nonzero blocks of $\mathbb F_2^2$. Write $[x,v]$ for the sum modulo two of the coordinate determinants, $|v|$ for the number of nonzero blocks and $S(v)=\sum_{x\in C}a_x(-1)^{[x,v]}$. For $H=\sum_x|a_x|^2$ we need

$$
\sum_v 2^{-|v|}|S(v)|^4\le 9\cdot3^n H^2.
$$

Keep coordinates $I$ and delete the remaining $b$ coordinates. For each projected sum $v$ draw edges $xy$ between distinct words with $x_I+y_I=v$. The number of incident vertices is at most $2^{b+1}$. To see this, consider any edge and any third incident vertex. On each nonzero block of $v$ all incident vertices use the same two possible letters. On a zero block the endpoints of the edge agree. A rainbow with the third vertex must therefore lie in the deleted coordinates. Forbid there one letter per position avoiding both endpoints. Exactly these two vertices survive among the incident vertices. Hence the edge incidence columns occur in a row restriction, possibly with repetitions, of the $b$-fold tensor power of the three-letter inequality matrix. Its rank over $\mathbb F_2$ is $2^b$. A spanning forest has independent columns and at least half as many edges as incident vertices, proving the assertion. At $b=0$ each nonzero sum determines at most one unordered pair.

Let $R_v$ sum $a_xa_y$ over ordered edges at $v$, and $X$ sum $|a_xa_y|$ over distinct ordered pairs with $x_I=y_I$. For fixed $x$, summing the squared absolute neighbor sums over $v$ costs at most $H+X$ by grouping $y$ by projection and taking absolute values. Cauchy–Schwarz over incident vertices gives

$$
\sum_v|R_v|^2\le2^{b+1}H(H+X).
$$

Keep each coordinate independently with probability $1/2$. Then $\mathbb E[4^{|I|}2^b]=3^n$. A projection collision at distance $d$ forces deletion of all $d$ disagreements, so

$$
\mathbb E[4^{|I|}2^b X]=3^n\sum_{x\ne y}|a_xa_y|3^{-d(x,y)}
\le3^n H.
$$

Indeed for each $x$, forbidding a random letter different from $x_i$ at every coordinate allows at most one other survivor. Thus $\sum_{y\ne x}2^{-d(x,y)}\le1$ and symmetrization proves the bound. Parseval on the kept coordinates applied to $S^2$ now identifies the weighted fourth moment with

$$
\mathbb E\,4^{|I|}\sum_v
\left|R_v+\mathbf 1_{v=0}\sum_x a_x^2\right|^2 .
$$

The two terms have norms at most $2\cdot3^{n/2}H$ and $(5/2)^{n/2}H$ respectively. The claimed fourth moment follows.

Let $\rho(x,y,z)$ count rainbow coordinates. For complex coefficients $|a_x|,|b_{yz}|\le1$,

$$
\left|\sum_{x,y,z\ {\rm distinct}}
a_x b_{yz}2^{-d(y,z)}(-1)^{\rho(x,y,z)}\right|\le 5 M L^n.
$$

Indeed $\rho$ modulo two is $[x,y+z]+[y,z]$ by counting disagreements. Adding back the two excluded $x$ terms costs at most $2M$ by the row bound. Hölder's inequality and uniqueness of the unordered pair for each sum give the remaining bound

$$
M^{3/4}\left(2\sum_v2^{-|v|}|S(v)|^4\right)^{1/4}
\le M^{3/4}(18\cdot3^nM^2)^{1/4}\le36^{1/4} M L^n.
$$

Finally, keep a coordinate free with probability $p$ and otherwise forbid a random symbol. For letters $a,b,c'$ of a triple, use a factor $q$ times the survival indicator on a restricted position. On a free position use $2^{-\mathbf 1_{b\ne c'}}$ times the parity sign for a rainbow. Their mean is

$$
2^{-\mathbf 1_{a\ne b}-\mathbf 1_{a\ne c'}}
(1+(1+2p)\eta_{ab}\eta_{ac'}).
$$

Indeed the values are $1,(1+p)/2,1/2,-p/2$ for all equal, $b=c'\ne a$, just one of $b,c'$ equal to $a$, and a rainbow, respectively. This supplies the products in $F(1+2p)$ apart from the tilt.

The tilt in a surviving position is $E^{\mathbf 1_{a\ne b}+\mathbf 1_{a\ne c'}-1}$. Expand in characters of $a$, leaving coefficients depending on $(b,c')$. On two surviving letters the constant and sign coefficients have absolute bounds $(E+E^{-1})/2$ and $(E-E^{-1})/2$, which sum to $E$. On a free position the three values for $b=c'$ are a permutation of $(E^{-1},E,E)$, giving coefficient bounds $(2E+E^{-1})/3$ and twice $(E-E^{-1})/3$. These also cover the permutation of $(1,1,E)$ when $b\ne c'$. The three bounds sum to $(4E-E^{-1})/3$.

With $j$ free coordinates and $m\ge3$ survivors, projections are injective, so after expansion each coefficient factors between the first projected word and the ordered pair of the others. Apply the signed estimate to each term on the projected code. For fewer survivors the sum vanishes. Including the restriction factors and normalization gives an upper bound

$$
5q^{n-j}(m/M)E^{n-j}K^j .
$$

Conditionally on the free positions the mean of $q^{n-j}m/M$ is one. Averaging in $j$ proves the stated estimate for $F$.

[Back to overview](README.md)
