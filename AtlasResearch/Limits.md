# A limitation of scalar polynomial tests for trifferent codes

The signed-triple estimate in [the Davis project](https://itsdavis.com/solved-conjectures/results/trifference/moment/) strengthens a key input to the polynomial method of [Girardi, Della Fiore, Lami and Dalai](https://arxiv.org/pdf/2612.20309v1), abbreviated GDLL. How far can this estimate go by itself, even with unrestricted choices of test polynomial and distance tilt?

We exhibit a common distance distribution with feasible polynomials at **every** nonnegative tilt. Its formal code size is

$$
M=\left\lfloor(3/2)^n e^{-0.000016n}\right\rfloor .
$$

Consequently the scalar inequalities specified below cannot yield a saving greater than $0.000016$ in the natural logarithm of the exponential base. This holds even if the signed estimate is imposed separately at every possible number of free coordinates. In particular the $0.000042831$ saving announced in GDLL footnote 1 would require additional information beyond this system.

The model allows fractional pair counts and independent choices of the remaining polynomial data at different tilts. It gives no construction of trifferent codes. The actual polynomials from a code have additional relations between different tilts and different triples. This distinction matters for any interpretation of the limitation.

## The scalar system

Put $q=3/2$, $\mu=Mq^{-n}$, $L=(9/2)^{1/4}$. Let $A_d$ model the average number of words at distance $d$ from a codeword. Require nonnegative entries, $A_0=1$, $\sum_d A_d=M$ and the bounds

$$
\begin{aligned}
\mu(1/2+t)^n&\le\sum_{d=0}^n A_d t^d\le 2(1/2+t)^n
&& (1/2\le t\le1),\\
\sum_{d>0}2^{-d} A_d&\le1,\qquad
M\sum_{d>0}2^{-4d/3}A_d\le2(1+2^{-4/3})^n .
\end{aligned}
$$

These include the two estimates in GDLL Lemma 1. Write $W_d=2^{-d}A_d$ and define at each $h\ge0$

$$
B_h=\sum_{d>0}W_de^{h(d-n/2)},\qquad
D_h(s)=\sum_{d>0}W_de^{2h(d-n/2)}
\left(\frac{1+s}{2}\right)^d .
$$

Require a real polynomial $P_h$ of degree at most $n$ with nonnegative coefficients, $P_h(0)\ge B_h^2$, and $F_h=P_h-D_h$ satisfying $F_h(1)=0$. Also require $F_h$ to be a nonnegative combination of products $(1+s)^a(1-s)^b$ with $b\ge1$, $a+b\le n$. These properties follow for codes by expanding GDLL equation (36) and applying Jensen's inequality.

Finally let $E=e^h$ and $K=L(4E-E^{-1})/3$. Write

$$
F_h(1+2p)=\sum_{m=0}^n \binom nm c_m p^m(1-p)^{n-m}.
$$

Require $|c_m|\le5 E^{n-m}K^m$. This is the fixed-size restriction estimate in the proof of equation (6) of the Davis project, after conditioning on $m$ free coordinates. Summing it gives $|F_h(1+2p)|\le5((1-p)E+pK)^n$ for $0\le p\le1$.

**Theorem.** For every sufficiently large multiple $n$ of $6000$ the scalar system is feasible at the displayed $M$, using one vector $(A_d)$ for all $h\ge0$.

## Choosing a distance distribution

Set $N=10^6$ and use the following parameters. The last row is an auxiliary bound for the background distribution.

| $i$ | $\sigma_i$ | $b_i$ | $u_i$ |
| --- | --- | --- | --- |
| 1 | 0.044 | 0.2 | 0 |
| 2 | 0.030 | 2.0 | 132 |
| 3 | 0.023 | 3.2 | 302 |
| 4 | 0.017 | 5.1 | 503 |
| 5 | 0.012 | 7.3 | 710 |
| 6 | 0.007 | 9.8 | 952 |
| 7 | 0.003 | 12.6 | 1171 |
| 8 | 0 | 15.75 | 1360 |

Start from $A_d^{*}=\mu 2^{d-n}\binom nd$, with total mass $M$. Increase $A_0$ to one and add $2^{d_i}e^{-b_i n/N}$ to $A_{d_i}$ for $1\le i\le7$, where $d_i=(1/2-\sigma_i)n$. Pay for all these additions from $A_{2n/3}$. This is possible with at least half of the donor mass left. Indeed the donor is a modal atom of $M$ times the binomial law of parameter $2/3$, hence has mass at least $M/(n+1)$, while the additions total at most $1+7\cdot2^{n/2}$.

Moving mass downward in distance preserves the lower bound on the generating function since the starting distribution gives equality. For $1/2\le t\le1$ each added positive-distance atom contributes at most $e^{-b_i n/N}(1/2+t)^n$, by $\sqrt{2t}\le1/2+t$. This proves the upper bound for large $n$. At $t=1/2$ it also gives the required row bound since $A_0=1$.

For the remaining distance bound put $z=2^{-4/3}\in(0.36,0.4)$. The background contributes at most $(q(1/2+z))^n$ to $M\sum_{d>0}A_d z^d$. Each addition contributes at most $(q2^{-0.456/3})^n$. Both bases are below $1.36$.

## Moving a coefficient to degree zero

At any tilt it suffices to find an integer $1\le j\le n$ such that

$$
[s^j]D_h(s)\ge B_h^2
$$

and, for all $s\ge1$,

$$
B_h^2 s^j \le \frac{5}{n+1} E^n (1+\alpha(s-1))^n,\qquad
\alpha=\frac{K/E-1}{2}.
$$

Indeed set $P_h=D_h+B_h^2(1-s^j)$. The expansion of $1-s^j$ in powers of $1+s$ and $1-s$ keeps just the odd powers of $1-s$, with positive coefficients, by subtracting the two binomial expansions.

To check the fixed-size constraints, the degree-$n$ Bernstein coefficients of $B_h^2((1+2p)^j-1)$ are nonnegative. This follows by expanding in $p$ and raising each term to total degree $n$ using $p+(1-p)=1$. Compare at a fixed $p$ to $5((1-p)E+pK)^n/(n+1)$. For any desired index $m$, take $p$ such that $pK/((1-p)E+pK)=m/n$. The term of index $m$ in the binomial expansion of $((1-p)E+pK)^n$ is then at least $1/(n+1)$ times the sum, since it is a modal term. This proves the desired coefficient estimate, including the endpoints by direct evaluation.

For $x=j/n$ the cost of replacing $(1+\alpha(s-1))^n$ by $s^j$ is bounded by

$$
\sup_{s\ge1}\left\{x\log s-\log(1+\alpha(s-1))\right\}
\le\frac{\max(0,x-a)^2}{2a(1-a)}
\qquad (0<a\le\alpha,\quad x\le1/2,\quad a<1/2).
$$

Replace $\alpha$ by $a$ and maximize. The value is zero for $x\le a$ and otherwise is the relative entropy $x\log(x/a)+(1-x)\log((1-x)/(1-a))$. Its value and slope vanish at $a$ and its second derivative is at most $1/(a(1-a))$ on $[a,1/2]$.

## Small tilts

Write $u=Nh$. Suppose $u_i\le u\le u_{i+1}$ for some $i\le7$. Take $j=d_i/2$. The added atom and the central binomial term give

$$
[s^j]D_h(s)\ge \frac1{n+1}\exp\left(-\frac nN(b_i+2\sigma_i u)\right).
$$

On the other hand

$$
B_h\le8\exp\left(-\frac nN\min_{1\le t\le8}(b_t+\sigma_t u)\right).
$$

The first seven rows account for the added atoms. The background is at most $\mu\cosh(h/2)^n$ and $N\log\cosh(h/2)\le1360^2/(8N)<1/4$, explaining row eight.

For every $t$ one has $2(b_t+\sigma_t u)-b_i-2\sigma_i u\ge0.1$. To verify this affine inequality it suffices to check the endpoints. The minimum gaps for the seven intervals in order are

$$
0.104,\quad0.172,\quad0.304,\quad0.22,\quad0.764,\quad5.306,\quad10.74 .
$$

This proves the diagonal condition for all sufficiently large $n$. For the signed condition take $a=0.2282< (L-1)/2\le\alpha$. Direct substitution in the table gives

$$
N\frac{\max(0,1/4-\sigma_i/2-a)^2}{2a(1-a)}\le u_i.
$$

Thus the cost is at most $h$, absorbed by $E^n$. The remaining factor $B_h^2\le64 e^{-0.4 n/N}$ is eventually below $5/(n+1)$.

## All larger tilts

Let $u\ge1360$ and $\theta=e^h/(1+e^h)$. Take $d=\lfloor(n+1)\theta\rfloor$, $j=\lfloor d/2\rfloor$. The $d$ term is a modal term in the background sum $\mu\cosh(h/2)^n$. In particular

$$
W_d^* e^{h(d-n/2)}\ge\frac{\mu\cosh(h/2)^n}{n+1},
\qquad W_d^*=2^{-d}A_d^*\le\mu .
$$

At least half the atom survives. Squaring this inequality, dividing by $W_d^*$ and taking a central binomial coefficient shows

$$
[s^j]D_h(s)\ge\frac{\mu\cosh(h/2)^{2n}}{2(n+1)^3}.
$$

All seven rows satisfy $b_i+1360\sigma_i>16$. Since $\mu\ge e^{-16n/N}/2$ for large $n$, the added atoms each contribute at most $\mu$ to $B_h$. Hence $B_h\le8\mu\cosh(h/2)^n$, proving the diagonal condition uniformly in this range.

When $1360/N\le h\le\log 2$, concavity of $\alpha=(L(4-e^{-2h})/3-1)/2$ and its endpoint values give $\alpha\ge 0.2282+h/4$. Also $x\le1/4+h/8+1/(2n)$ since the derivative of $\theta$ is at most $1/4$. Thus $x-\alpha\le0.0218$ for large $n$. In the entropy estimate take $a=\min(\alpha,1/2)$, using zero cost directly when $\alpha\ge1/2$. The cost is below $1350/N$. The increasing function $h-2\log\cosh(h/2)$ is already greater than $1350/N$ at $1360/N$ by $\log\cosh(h/2)\le h^2/8$.

For $h\ge\log 2$ we have $\alpha>0.4$. The cost with $a=0.4$ is below $0.021$ while $h-2\log\cosh(h/2)\ge\log(16/9)>0.021$. Thus throughout the larger-tilt range the signed condition holds, since $64\mu^2\le5/(n+1)$ for large $n$. This finishes the proof.

The accompanying rational certificate checks the finite comparisons. The construction leaves open how much one can gain by requiring the polynomials at different tilts to arise from a common collection of triples.

## Strengthening to all ternary Delsarte inequalities

**Theorem.** The same obstruction at $0.000016$ persists after imposing positive semidefiniteness of the full symmetrized pair matrix and of its centered covariance, in addition to the entire scalar system. Even the pair bounds conditional on every number of unrestricted coordinates in the random projection argument hold.

For actual codes let $J$ be the outer product of the indicator vector with itself, averaged over all Hamming isometries and divided by the marginal inclusion probability $M/3^n$. At distance $d$ its entries are $A_d/(2^d\binom nd)$ by transitivity. Its diagonal is one, its row sums are $M$ and $J-(M/3^n)\mathbf1\mathbf1^T$ is positive semidefinite by the covariance identity. Thus this formulation includes every spectral nonnegativity constraint on the radial pair counts.

To attain these requirements, smooth all seven spikes. Let $p_i=1/2-\sigma_i$, $a_i=\exp(-b_i n/N)$ for $i\le7$. Define $K(p)$ as the ternary three-by-three matrix with diagonal $1-p$ and off-diagonal $p$. Take

$$
J=cI+\beta K(1/2)^{\otimes n}+\sum_{i=1}^7 a_i K(p_i)^{\otimes n}.
$$

Choose $c,\beta$ so that

$$
c+\beta 2^{-n}+\sum_i a_i(1-p_i)^n=1,\qquad
c+\beta q^n+\sum_i a_i(1+p_i)^n=M .
$$

Subtracting gives $\beta/\mu\to1$, since $1+p_i\le1.497<q e^{-16/N}$, and then $c\to1$. Both are positive for large $n$, with $c\le1$ and $\mu/2\le\beta\le\mu$. The eigenvalues of $K(p)$ are $1+p$ and $1-2p$ with multiplicities one and two respectively. Every tensor power used here is positive semidefinite. Centering kills only the constant eigenvalue. This proves the stated matrix constraints.

For these pair counts we have

$$
\sum_d A_d t^d=c+\beta(1/2+t)^n+\sum_i a_i(1-p_i+2p_i t)^n .
$$

On $[1/2,1]$ the upper bound follows from $c+\beta+\sum_i a_i\le2$ for large $n$. For the lower bound divide by $(1/2+t)^n$. Each ratio is nonincreasing, and at $t=1$ the ratio of the full sum is $\mu$. This also gives the row bound at $t=1/2$ using $A_0=1$.

More precisely substitute $t=(1+v)/2$ and compare in the degree-$n$ Bernstein basis on $0\le v\le1$. At index $m$ the coefficient is $c+\beta q^m+\sum_i a_i(1+p_i)^m$, between $\mu q^m$ and $2q^m$ by the same ratio argument in $m$. These are exactly the projection bounds for $m$ free coordinates. Indeed the generating function on the left averages the pair weight with factor one on free positions and $1/2$ on disagreements at restricted positions. For an actual code, conditional on $m$, the two bounds follow by the squared mean and the survivor bound $2q^m$.

For $z=2^{-4/3}$ the diagonal singleton contributes nothing to the bound on the sum over $d>0$. Use $z<0.397$ and $p_i\ge0.456$. The exponential bases after multiplication by $M$ are bounded by

$$
q(1/2+z)<1.36,\qquad
q(1-0.456(1-2z))<1.36<1+z .
$$

This proves the remaining pair constraint for sufficiently large $n$.

The contribution of the $i$th product law to $W_d$ equals $a_i$ times the binomial mass with parameters $n,p_i$. Its contribution to $B_h$ is at most

$$
a_i\cosh(h/2)^n(1-2\sigma_i\tanh(h/2))^n
\le \cosh(h/2)^n\exp(-(b_i+\sigma_i v)n/N),
\qquad v=2N\tanh(h/2).
$$

For $0\le u=Nh\le1360$ we have $u-0.001\le v\le u$ by $\tanh x\ge x-x^3/3$ for $x\ge0$. Let $m(u)=\min_{t\le8}(b_t+\sigma_t u)$. Thus

$$
B_h\le8\exp\left(-\frac nN(m(u)-0.000044-u^2/(8N))\right).
$$

For $u_i\le u\le u_{i+1}$ take the same $j=d_i/2$ as before. The mass at $d_i=np_i$ is now at least $a_i/(n+1)$ by the binomial mode bound. The diagonal lower bound therefore loses at most a factor $n+1$. There remains a strictly positive gap. In fact, for all seven intervals,

$$
2m(u)-b_i-2\sigma_i u-\frac{u^2}{4N}-0.000088>0.07.
$$

Check the previously tabulated seven gaps after subtracting $u_{i+1}^2/(4N)+0.000088$ respectively. This proves the diagonal condition and exponential smallness of $B_h^2$. The same $j$ gives the same signed cost bound.

For $u\ge1360$, monotonicity gives $v\ge1359.999$, so every $b_i+\sigma_i v>16$. The seven contributions are each bounded by $\mu\cosh(h/2)^n$ for large $n$. The background retains at least half its old weight since $\beta\ge\mu/2$. The two large-tilt estimates therefore apply without change. Taking $P_h$ by the same coefficient transfer at each tilt finishes the proof.

This argument rules out the specified inequalities as a route to the stronger exponent. It allows the extra polynomial data to depend on the tilt. It does not rule out a joint optimization using one underlying triple distribution.
### Repeated differences

The same matrices even satisfy the linear, averaged repeated-difference bounds. For distinct words $x,y$ we have $J_{xy}\le 8(0.544)^n$ since the diagonal singleton contributes zero and every entry of each remaining factor is at most $0.544$. Thus $M J_{xy}\le8(0.816)^n<1$ for sufficiently large $n$. For a fixed nonzero ternary shift $v$ of weight $w$, the formal average number of ordered pairs at that shift is

$$
\frac{M}{3^n}\sum_x J_{x,x+v}=M J_{0,v}<1.
$$

In particular this respects the per-shift numerical inequalities from [Mergen's repeated-difference bound](https://www.gokhanmergen.com/agentic-information-theory/papers/trifferent-fourier-support-rank.html), even after summing over the $2^w$ shifts with any specified support. This concerns averages under isometries. It gives no simultaneous integer realization, rank witnesses or bound on the affine dimension of an actual code.


[Back to overview](README.md)
