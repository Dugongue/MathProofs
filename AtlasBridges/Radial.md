# A fifth-power capacity inequality for positive semidefinite permanents

This gives a sufficient condition for [ProofAtlas 205](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). It applies to families of permutations, including groups with sufficiently small bases. The full permanent dominance question remains open here.

## 1. Statement and consequences

Let $A=(a_{ij})$ be a complex Hermitian positive semidefinite matrix of order $n$. Set $B=(|a_{ij}|^5)$ entrywise. For any nonnegative square matrix $M$, put
$$
 \operatorname{cap}(M)=\inf_{u_i>0}\prod_i (Mu)_i/u_i .
$$

**Theorem.** One has
$$
                  \operatorname{per}(A)^5\ \ge\ \operatorname{cap}(B). \tag{1}
$$
The inequality is strict if $A$ has positive diagonal and any nonzero off-diagonal entry.

The Gaussian argument in Sections 2 and 3 adapts [Teng Zhang, *A solution to Chollet's permanent conjecture*, Sections 2 and 3 and Appendix A](https://arxiv.org/pdf/2612.07595). In particular the balancing variables, radial functions and covariance change come from that work. We prove the estimates used here directly. The fifth-power comparison in Sections 4 and 5 bypasses the main theorem of that preprint.

**Permutation families.** Let $\mathcal F\subseteq S_n$. Assume that for every random permutation $h$ supported on $\mathcal F$, its Shannon entropy in natural units satisfies
$$
                  5 H(h)\le\sum_i H(h(i)).                         \tag{2}
$$
Then
$$
               \sum_{h\in\mathcal F}\prod_i |a_{i,h(i)}|
                         \ \le\ \operatorname{per}(A).             \tag{3}
$$
Indeed, when the sum $Z$ on the left is positive, give $h$ probability proportional to its summand. For every positive $u$, the product of $u_{h(i)}/u_i$ is one. Thus
$$
 5\log Z
 = 5H(h)+\sum_i\mathbb E\log(b_{i,h(i)}u_{h(i)}/u_i)
 \le \sum_i \log((Bu)_i/u_i).
$$
The last step uses (2) and the entropy inequality
$H(p)+\sum_j p_j\log w_j\le\log\sum_j w_j$ on each row, obtained by Jensen's inequality on the support of $p$. Take the infimum and apply (1). The case $Z=0$ follows from the Gaussian identity below.

A determining set $S$ is a set of domain points such that restriction to $S$ distinguishes the members of $\mathcal F$. Condition (2) holds whenever a distribution on determining sets includes each point with probability at most $1/5$. For each such set, $H(h)=H(h|_S)\le\sum_{i\in S}H(h(i))$, and one averages.

For a permutation group $G$, a determining set is a base. If $G$ is transitive, the translates of a base of size $b$ have uniform inclusion probability $b/n$ under a uniform translating element. Hence (3) holds whenever $5b\le n$. For every nonzero character $\chi$ of such a $G$, unitarity gives $|\chi(g)|\le\chi(1)$ and therefore
$$
  \left|\sum_{g\in G}\chi(g)\prod_i a_{i,g(i)}\right|
                         \le\chi(1)\operatorname{per}(A).
$$
In particular this includes **all primitive groups of degree at least 125 that do not contain the alternating group**, by the base bound $\max(\sqrt n,25)$ of [Halasi, Liebeck and Maróti, Corollary 1.3](https://arxiv.org/pdf/1802.06972#page=2).

## 2. Balancing and the capacity upper bound

A zero diagonal entry forces a zero row, giving zero on both sides of (1). For positive diagonal, normalization $A\mapsto DAD$ with $D$ positive diagonal scales both sides by $(\det D)^{10}$. Indeed capacity under left and right diagonal scaling acquires the product of the two determinants by change of variables. We may assume $a_{ii}=1$. Remove isolated indices with no nonzero off-diagonal entry. Each contributes a factor one to both permanent and capacity. If none remain, equality holds.

Put $c_{ij}=|a_{ij}|^2\le1$. For $r>0$ define $x=x(r)>0$ and $u=u(r)$ by
$$
 r=\frac{x^2}{1+x},\qquad
 u=\frac{x}{1+r}=1-\frac{1}{1+x+x^2}.
$$
There exist positive $r_i$ with $u_i=u(r_i)$ satisfying
$$
                    r_i u_i=\sum_{j\ne i} c_{ij}u_j.               \tag{4}
$$
Indeed $u$ is increasing, and $F(r)=ru(r)$ increases continuously from zero to infinity. Let $m,M$ be the minimum and maximum off-diagonal row sums of $C=(c_{ij})$, so $m>0$. The map
$$
 (r_j)_j\mapsto
 \left(F^{-1}\left(\sum_{j\ne i}c_{ij}u(r_j)\right)\right)_i
$$
is increasing in every coordinate and maps $[m,M]^n$ into itself. Starting at the lower corner and iterating gives an increasing bounded sequence whose limit solves (4).

For $i\ne j$ we have $c_{ij}\le r_i$. When $u_j\ge u_i$ use (4) in row $i$. Otherwise apply it in row $j$ to obtain $c_{ij}\le r_j<r_i$ by symmetry. Hence
$$
 \sum_{j\ne i}c_{ij}^{5/2}\frac{u_j}{u_i}
 \le \min(1,r_i)^{3/2} r_i .
$$
Evaluating capacity at this $u$ gives
$$
 \frac15\log\operatorname{cap}(B)
       \le\sum_i K(r_i),\qquad
 K(r)=\frac15\log(1+\min(r,r^{5/2})).                             \tag{5}
$$

## 3. A radial Gaussian lower bound

Write $a_{ij}=v_i^*v_j$ with unit vectors in $\mathbb C^n$. Let $z$ have standard circular complex Gaussian law $\mu$, of density $\pi^{-n}e^{-z^*z}$, and set $L_i=v_i^*z$. Then
$$
                \operatorname{per}(A)=\mathbb E_\mu\prod_i|L_i|^2 .
$$
For example, compare coefficients of $\prod_i s_it_i$ in the Gaussian identity
$\mathbb E_\mu\exp(\sum_i s_iL_i+t_i\overline{L_i})=\exp(\sum_{i,j}a_{ij}s_it_j)$, which follows by integrating the independent real and imaginary coordinates.

For $x>0$ take Zhang's radial function from [equation (3.4)](https://arxiv.org/pdf/2612.07595#page=9),
$$
 f_x(t)=
 \begin{cases}
 e^{xt/(1+x)}/(1+x) & 0\le t\le 1/x,\\
 xe^{1/(1+x)}t/(1+x) & t\ge 1/x .
 \end{cases}
$$
The function is continuous and $\int_0^\infty f_x(t)e^{-t}\,dt=1$, since the two pieces integrate to $1-e^{-1/[x(1+x)]}$ and $e^{-1/[x(1+x)]}$. The ratio $f_x(t)/t$ decreases up to the join and then stays constant below one. Its terminal value is less than one by $\log(1+1/x)>1/(1+x)$. Moreover $\log f_x(|w|^2)$ is subharmonic in $w$ because its slope with respect to $\log |w|^2$ increases from zero to $1/(1+x)$ and then jumps to one.

For arbitrary positive $x_i$,
$$
                   \operatorname{per}(A)
                       \ge\mathbb E_\mu\prod_i f_{x_i}(|L_i|^2).   \tag{6}
$$
To replace one factor, use a unitary change making $L_i=z_1$ and hold the other coordinates fixed. The product of the other factors, replaced or original, is subharmonic in $z_1$. Indeed its logarithm is a sum of subharmonic functions with the usual convention at zeros, and exponentiation is convex increasing. An identically zero product is harmless. Its circular mean is thus nondecreasing in $t=|z_1|^2$. The density difference $(t-f_{x_i}(t))e^{-t}$ has integral zero and changes sign once, from negative to positive. Integrating it against the circular mean gives a nonnegative result, by subtracting the mean's value at the crossing. This proves (6) by successive replacement. All factors have at most polynomial growth.

Take $x_i=x(r_i)$ from (4), $T=\sum_i u_i v_i v_i^*$, and let $\nu$ be the centered circular Gaussian with covariance $I+T$. Then $v_i^*T v_i=(1+r_i)u_i=x_i$. Define
$$
 \Phi(x)=\int_0^\infty\log f_x((1+x)t)e^{-t}\,dt,\qquad
 D(x)=x-\log(1+x).
$$
Under $\nu$, $|L_i|^2$ has the law of $1+x_i$ times a mean-one exponential. Changing measure in (6) and using Jensen's inequality for the logarithm gives
$$
 \log\operatorname{per}(A)
 \ge \sum_i\Phi(x_i)+\log\det(I+T)-\operatorname{tr}T .
$$
Indeed the log density ratio $\log(d\mu/d\nu)$ has expectation $\log\det(I+T)-\operatorname{tr}T$ under $\nu$ by the Gaussian density formula. Cauchy–Schwarz gives $v_i^*(I+sT)^{-1}v_i\ge1/(1+s x_i)$. Integrating the derivative of $\log\det(I+sT)$ on $[0,1]$ yields
$$
 \log\det(I+T)
 =\int_0^1\sum_i u_i v_i^*(I+sT)^{-1}v_i\,ds
 \ge \sum_i u_i\frac{\log(1+x_i)}{x_i}.
$$
Since $\operatorname{tr}T=\sum_i u_i$, this proves
$$
 \log\operatorname{per}(A)\ge\sum_i G(r_i),\qquad
 G(r)=\Phi(x)-\frac{D(x)}{1+r},\quad x=x(r).                     \tag{7}
$$

## 4. Scalar comparison away from the join

We show $G(r)>K(r)$ for every $r>0$. Write $v=x(1+x)$, $a=1/v$ and $E_1(a)=\int_a^\infty e^{-t}\,dt/t$. The integrand defining $\Phi$, apart from the exponential weight, equals $xt-\log(1+x)$ below $a$ and $\log(xt)+1/(1+x)$ above. Integration by parts on the upper piece gives
$$
 \Phi(x)=D(x)-xe^{-a}+E_1(a),\qquad
 \Phi'(x)=\frac{x}{1+x}-\frac{x^2}{(1+x)^2}e^{-a}.
$$
In particular $G$ extends continuously to zero with $G(0)=0$, using $0<E_1(a)\le e^{-a}/a$. Differentiation in $r$ gives
$$
 G'(r)=\frac{D(x)}{(1+r)^2}
       +\frac{x}{x+2}\left(\frac{v}{1+v}-e^{-1/v}\right).
$$
Set $J(r)=(1+r)^2G'(r)/r$. We need
$$
      J(r)>\frac35\quad(r>0),\qquad
      J(r)<\frac{50}{61}\quad(2/3\le r\le1).                 \tag{8}
$$

For the lower bound, $e^{1/v}\ge1+1/v+1/(2v^2)$ implies
$$
 J(r)\ge \frac{D(x)}r+
       \frac{1+v}{(x+2)(2v^2+2v+1)}.
$$
With $y=x/(1+x)$, the logarithm series gives
$$
 \frac{D(x)}r
 =\sum_{k\ge0}\frac{y^k}{(k+1)(k+2)}
 \ge \frac12+\frac y6+\frac{y^2}{12}.
$$
For $x\ge1$ the gain over $1/2$ from the last two terms is at least $5/48$. For $1/2\le x\le1$ the gain from $y/6$ and the extra rational term is at least $1/18+1/13$, since $(1+v)/(2v^2+2v+1)$ decreases with $v$. For $x\le1/2$ the extra rational term alone exceeds $1/10$, using $v\le3/4$. This proves the first bound.

For $2/3\le r\le1$ one has $6/5<x\le\varphi=(1+\sqrt5)/2<5/3$, $v>13/5$. By the same series $D(x)/r$ increases up to $D(\varphi)=\varphi-2\log\varphi<2/3$ on this interval, using the elementary bounds in Section 5. For $0<s<1$,
$$
 \frac1{1+s}-e^{-s}\le \frac{s^2}{2}.
$$
Indeed subtract the lower Taylor bound $1-s+s^2/2-s^3/6$ from $1-s+s^2-s^3/(1+s)$. Taking $s=1/v$ gives
$$
 J(r)<\frac23+\frac{25}{6}\frac5{11}\frac{25}{338}
             <\frac{50}{61},
$$
where $(1+r)^2/r\le25/6$. This proves (8).

On $0<r<1$ the derivative $K'(r)$ multiplied by $(1+r)^2/r$ is
$$
 W(r)=\frac{\sqrt r(1+r)^2}{2(1+r^{5/2})}.
$$
It increases, since its derivative has the sign of $1+5r-4r^{5/2}$. At $r=2/3$, writing $t=\sqrt{2/3}>4/5$, we have $W(2/3)=25t/(18+8t)>50/61$.

* On $[0,2/3]$, compare $K$ with $U(r)=(3/5)(\log(1+r)-r/(1+r))$. We have $G(r)>U(r)$ for $r>0$ by integration of (8). The derivative of $U-K$ changes sign at most once, from positive to negative, so its minimum occurs at an endpoint. At zero the difference vanishes. At $2/3$ it is positive, since $1+(2/3)^{5/2}<37/27$ and $\log(125/37)>6/5$. For the latter inequality use $\log(125/37)>2(w+w^3/3+w^5/5)$ with $w=44/81$.
* On $[2/3,1]$, (8) and $W(2/3)>50/61$ give that $G-K$ is decreasing.
* For $r>1$, $K'(r)=1/(5(1+r))<(3/5)r/(1+r)^2<G'(r)$.

It remains to check the single endpoint $G(1)>(\log 2)/5$.

## 5. The endpoint by rational inequalities

At $r=1$ we have $x=\varphi$, $a=\varphi^{-3}=\sqrt5-2$. For $0<a<1$,
$$
 E_1(a)=-\gamma-\log a+\sum_{k\ge1}\frac{(-1)^{k+1}a^k}{k\,k!},
 \qquad
 \gamma=\lim_{n\to\infty}\left(\sum_{j=1}^n\frac1j-\log n\right).
$$
For completeness, differentiation gives the series up to a constant. Integration by parts identifies the limit of $E_1(a)+\log a$ at zero with $\int_0^\infty e^{-t}\log t\,dt$. Replacing $e^{-t}$ by $(1-t/n)_+^n$ yields
$$
 \frac{n}{n+1}\left(\log n-\sum_{j=1}^{n+1}\frac1j\right)
$$
by substitution and integration of $[1-(1-s)^{n+1}]/s$ on $[0,1]$. Dominated convergence gives the stated constant.

Here all terminating decimals are rational bounds. Squaring gives
$1.61803<\varphi<1.61804$ and $.23606<a<.23608$. For $0<w<1$ let
$$
 P_m(w)=2\sum_{j=0}^m\frac{w^{2j+1}}{2j+1}.
$$
Then
$$
 P_m(w)<\log\frac{1+w}{1-w}
       <P_m(w)+\frac{2w^{2m+3}}{(2m+3)(1-w^2)}.
$$
With $w=1/3$ and $m=4$ this gives $.69314<\log 2<.6932$. With $w=(\varphi-1)/(\varphi+1)=a$ we have $\log\varphi>P_3(.23606)>.48118$.

To bound $\gamma$, the sequence
$$
 \sum_{j=1}^n\frac1j-\log n-\frac1{2n}+\frac1{12n^2}
$$
decreases to $\gamma$. Indeed its successive difference, term $n$ minus term $n+1$, is
$$
 \log(1+1/n)-\frac1{2n}-\frac1{2(n+1)}
             +\frac1{12n^2}-\frac1{12(n+1)^2}.
$$
As a function of a positive real argument $n$ this tends to zero at infinity and has derivative $-1/[6n^3(n+1)^3]$. Thus the term at $4$ gives $\gamma<25/12-2(.69314)-1/8+1/192<.5773$.

The alternating series bounds give
$$
 \begin{aligned}
 e^{-a}&\le1-a+a^2/2-a^3/6+a^4/24<.7898,\\
 E_1(a)&\ge-\gamma+3\log\varphi+a-a^2/4+a^3/18-a^4/96 .
 \end{aligned}
$$
Consequently $\varphi e^{-a}<1.6181(.7898)<1.278$ and
$$
 \begin{aligned}
 G(1)&=\varphi/2-\log\varphi-\varphi e^{-a}+E_1(a)\\
 &>.809+2(.48118)-1.278-.5773+.2360-.014+.00072-.000034\\
 &>.6932/5>(\log 2)/5 .
 \end{aligned}
$$
This proves the strict scalar comparison. Equations (5) and (7) now prove (1) including its strictness assertion. No optimality of the fifth power or of the base threshold is claimed.
