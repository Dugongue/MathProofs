# Five Eisenstein angles and the count of planar orders with noncyclic multipliers

Let $v(x)=x^2+x+1$. An abelian planar difference set of order $n$ consists of $n+1$ points in an abelian group of order $v(n)$, representing each nonzero difference exactly once. Its numerical multipliers are the units modulo the exponent of the group that take the set to a translate by scalar multiplication.

**Theorem.** Write $B(X)$ for the number of integers $2\le n\le X$ admitting such a set with noncyclic numerical multiplier group. For every $\epsilon>0$,

$$
B(X)\ll_\epsilon X^{74/125+\epsilon}.
$$

This improves the exponent $3/5$ in [A power saving for all noncyclic numerical multiplier groups](https://itsdavis.com/solved-conjectures/results/abelian-planar-difference-sets/noncyclic/). The authors’ decomposition, divisor argument and analysis of two large factors are used below. The additional step is an estimate on five angles with a common target. The exponent here is $0.592$. The result is partial progress on [ProofAtlas v36 status 12, rank 441](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). It leaves the prime-power conjecture open, in particular for cyclic multiplier groups.

We write $X^{a+o(1)}$ in upper bounds to allow a loss $O_\epsilon(X^\epsilon)$ for every positive $\epsilon$. Divisors of positive integers of size $X^{O(1)}$ cost $X^{o(1)}$ by the divisor bound. The same holds for Eisenstein integers of prescribed positive norm $X^{O(1)}$, since they divide that integer in the Euclidean ring $\mathbf Z[\omega]$, $\omega=(-1+i\sqrt3)/2$, and there are six units and at most two prime factors over each rational prime.

## The fixed subgroups

We recall the argument to specify the inputs for the count. Normalize the set $D\subset G$ to have sum zero. This determines a unique translate since $n+1$ is coprime to $v(n)$, and every numerical multiplier now preserves $D$. Each prime $p\mid n$ is a multiplier by the first multiplier theorem. Here is a proof in this case. In the group ring write $D$ and $G$ also for the sums of their elements, $D^-$ for the sum with signs of group elements reversed, and $D^{(p)}$ for the image under the scalar $p$. Then $DD^-=n+G$. Modulo $p$,

$$
C=D^{(p)}D^-\equiv D^p D^-\equiv D^{p-1}G\equiv G.
$$

All coefficients of $C$ are nonnegative, so $C-G$ has nonnegative coefficients of sum $n$. Also $CC^-=(n+G)^2$, so $(C-G)(C-G)^-=n^2$. The sum of squares is the square of the sum. One coefficient is therefore $n$ in $C-G$, giving an intersection of size $n+1$ between $pD$ and a translate of $D$. In particular $n$ itself is a multiplier.

Choose a subgroup $P$ of multipliers isomorphic to $\mathbf F_\ell^2$ for a prime $\ell$. On each primary component of $G$ the image is cyclic since the exponent there is an odd prime power. List the distinct kernel lines of the nontrivial images. Let $U_i$ be the fixed subgroup of line $i$, and let $U=G^P$. Put $b=|U|$, $h_i=|U_i|/b$, ordering the indices so that $h_1>h_2>\cdots>h_k$. Each primary component on which $P$ acts nontrivially contributes its full size in a single $U_i$ and its common fixed subgroup on every other axis. Hence

$$
v(n)=b\prod_{i=1}^k h_i,\quad h_i>1,\quad (h_i,h_j)=1\quad(i\ne j).
\tag{1}
$$

Any nonzero element fixed by a subgroup of multipliers has its unique representing pair fixed individually. Thus each nontrivial fixed subgroup carries a planar difference set by intersection. Write $b=v(d)$ with $d=0$ if $b=1$, and $b h_i=v(m_i)$. In a proper inclusion between nontrivial such groups of orders $v(y)<v(x)$, each nonzero coset of the smaller group has at most one selected point, by difference uniqueness. The resulting inequality $x-y\le v(x)/v(y)-1$ gives $y^2\le x$. In particular

$$
d^2\le m_i,\qquad m_i^2\le n .
\tag{2}
$$

One has $k\ge3$. Faithfulness gives at least two lines. For exactly two, an element of $D$ moved on both primary blocks would give four distinct points forming a parallelogram under the independent actions. Thus $D\subset U_1\cup U_2$. Let $s_0=|D\cap U|$, and let $r,t$ be the respective off-intersection counts. They are positive multiples of $\ell$ by the orbits. Counting differences inside each axis outside $U$, then outside both axes, gives

$$
b(h_1-1)=r(r-1+2s_0),\quad b(h_2-1)=t(t-1+2s_0),\quad
b(h_1-1)(h_2-1)=2rt .
$$

Hence $(r-1+2s_0)(t-1+2s_0)=2b=2(s_0^2-s_0+1)$. For $s_0\ge1$ the left side is too large. For $s_0=0$ its two factors are both odd if $\ell=2$ and both at least two otherwise. This proves the claim.

## Counting divisors and oriented axes

A subproduct will mean $K=b\prod_{i\in J}h_i$. There are at most $T^{1/2+o(1)}$ possible values up to $T$. For nonempty $J$ and $B_0\le b<2B_0$ we will also use the bound

$$
\#\{(K,b): K\le T\}\le T^{1/2+o(1)}B_0^{-1/2}.
\tag{3}
$$

Indeed $v$ has at most $\tau(b)$ roots modulo $b$, by its simple roots away from three and absence of a root modulo nine. Fix $\sigma>1/2$. The possible $h=v(m)/b>1$ with $m\ge d^2$ satisfy $\sum_h h^{-\sigma}\ll_\sigma\tau(b)b^{-\sigma}$, by splitting $m$ into intervals $[jb,(j+1)b)$. Here $m\ge b/3$ and $h\gg b(1+j)^2$. Thus $\prod_h(1+h^{-\sigma})-1\ll_\sigma\tau(b)b^{-\sigma}$. Multiply by $b^{-\sigma}$ and sum over $O(B_0^{1/2})$ values $b=v(d)$ in the range. The bound on the sum of $K^{-\sigma}$ gives (3), since $B_0\le T$. Summing dyadic ranges and adding the empty products proves the first assertion.

Work with $X\le n<2X$. Call an axis of order $m_i\ge2$ good when its numerical multiplier group has cyclic Sylow three-subgroup. On it the scalars $m_i,n$ have order three. Indeed each is a multiplier, satisfies $v(x)\equiv0$ modulo the exponent there, and the axis group has order $v(m_i)>3$ with at most one factor three. Thus $n$ acts as $m_i$ or $m_i^2$. The congruences lift to the full order $v(m_i)$ by uniqueness of the lift of a simple root away from three. At three both residues are one. Equivalently, for some $\xi_i\in\{\omega,\bar\omega\}$,

$$
m_i-\xi_i\mid n-\omega\quad\text{in }\mathbf Z[\omega].
\tag{4}
$$

In fact reducing modulo $m_i-\omega$ sends $\omega$ to $m_i$ modulo $v(m_i)$, and reducing modulo $m_i-\bar\omega$ sends it to $-1-m_i$.

We need two counting consequences when $m_1,m_2$ tend to infinity. Fix $K=b\prod_{i\ge3}h_i$ and $b$.

* If axis one is good and $m_2$ is known, write $n-\omega=(m_1-\xi_1)z$. The norm of $z$ is $Kh_2/b>1$. A rational $z$ would be an integer dividing the coefficient $-1$, impossible. Therefore for each choice of $z,\xi_1$, comparing coefficients of $\omega$ determines $m_1$. This gives $X^{o(1)}$ choices.
* If both axes are good, the same bound holds without specifying $m_2$. Indeed

$$
(m_1-\xi_1)(m_2-\xi_2)z=b(n-\omega),\qquad z\bar z=K.
$$

The gcd of the two factors divides $b$ since it divides both norms, whose gcd is $b$. Write $L$ for extraction of the coefficient of $\omega$ and set $A=L(z)$, $B=-L(\xi_2z)$, $C=-L(\xi_1z)$, $E=L(\xi_1\xi_2z)$. The coefficient identity gives

$$
(Am_1+C)(Am_2+B)=BC-AE-bA=\pm K-bA ,
$$

where the sign identity follows by expanding with $\omega^2=-1-\omega$. Now $K\ge v(m_3)\ge v(d^2)\ge b^2/3$ by (2) and direct expansion. If $A=0$, $z$ is an integer dividing $b$. For $k=3$ its norm $v(m_3)$ cannot be a square. For $k\ge4$, $K\ge3v(m_3)>b^2$, using $3v(d^2)-b^2=2(d-1)^2 v(d)$ and $m_3>1$ when $d=1$. If the right side vanishes with $A\ne0$, then $|A|=K/b$ and one of $m_1,m_2$ is at most $2\sqrt{K/3}/|A|\le2$ by $|B|,|C|\le 2\sqrt{K/3}$. These cases are excluded. Each signed divisor of the nonzero right side determines at most one pair, as desired.

For clarity we give a sufficient estimate for bad axes. Let $F(Y)$ count orders from 2 to $Y$ admitting noncyclic numerical Sylow three. The stronger [estimate of Davis and collaborators](https://itsdavis.com/solved-conjectures/results/abelian-planar-difference-sets/counting/) is $O(Y^{1/3}\log Y)$. Here $F(Y)\le Y^{1/2+o(1)}$ suffices and follows from the preceding arguments. Write $\rho=\limsup_{Y\to\infty}\log(1+F(Y))/\log Y$.

In this case choose $P$ of rank two at three containing the scalar $n$. The possible component of order three is fixed by $P$ and $n$ fixes nothing else. Thus $b\le3$, and the line of $n$ does not occur as a kernel. Since $k\ge3$, we have $k=3$. On a dyadic range $X\le n<2X$ put $m_i=X^{r_i}$, with $r_1\ge r_2\ge r_3$. Then $r_1+r_2+r_3=1+o(1)$, $r_1\le1/2+o(1)$, $r_2\ge1/4-o(1)$. All exponent counts may use dyadic boxes with an $o(1)$ change in the exponents.

If axis one is bad, first choose $m_1$, then count roots of $v(n)$ modulo $v(m_1)$. The exponent is at most $1-(2-\rho)r_1+o(1)\le(1+\rho)/3+o(1)$. If only the second of the first two is bad, fix $m_2,m_3,b$ and use the first counting consequence of (4). The exponent is at most $\rho r_2+r_3+o(1)\le(1+\rho)/3+o(1)$ since $r_2+r_3\le2/3+o(1)$ and $r_3\le r_2$. If both are good, only $m_3,b$ need be fixed and the second consequence applies. Thus $\rho\le(1+\rho)/3$, proving the estimate.

## The only scales left

Set $s=102/125=0.816$. If some subproduct lies in $[X^s,10X^{2-s}]$, its dyadic range $K\asymp T$ gives at most

$$
X^{o(1)}T^{1/2}(1+X/T)\ll X^{1-s/2+o(1)}
$$

orders, by (3) and the root bound. This is the required exponent $74/125$. Henceforth exclude such subproducts. Each $bh_i$ is $O(X)$ by (2), so is below $X^s$. Set $\beta=\log_X b$, $a_i=\log_X h_i$. All estimates using these variables need only dyadic ranges of $b$, the first five available $h_i$ and the remaining product. Their number is polylogarithmic.

If $a_1+a_2\ge 2-s$, fix $K=b\prod_{i\ge3}h_i$, of exponent $2-a_1-a_2+o(1)\le s+o(1)$. Both $m_1,m_2$ grow as positive powers, since $a_2\ge2-2s$. For good axes one and two this costs $X^{s/2+o(1)}$ by (3) and (4). If axis one is bad, write $r_1=\log_X m_1=(a_1+\beta)/2+o(1)$. Choosing $m_1$ and counting roots for $n$ costs exponent at most $1-3r_1/2+o(1)\le1-3(2-s)/8+o(1)$. If only the second of these two axes is bad, choose $K,b,m_2$ and use (3) and the first consequence of (4). The exponent is at most

$$
(2-a_1-a_2-\beta)/2+(a_2+\beta)/4+o(1)
\le1-3(2-s)/8+o(1).
$$

Both latter exponents are $0.556+o(1)$.

If $s\le a_1+a_2<2-s$ then the complementary $K$ is in the excluded interval. So $a_1+a_2<s$. If $\beta+a_1+a_2\ge2-s$, then $\beta>2-2s$. Choose $b=v(d)$ and $m_1$ subject to $b\mid v(m_1)$, then $n$ subject to $v(m_1)\mid v(n)$. Since $m_1\ge b/3$ by (2), the exponent is at most

$$
\beta/2+(a_1+\beta)/2-\beta+1-a_1-\beta+o(1)
=1-\beta-a_1/2+o(1)\le 1/2+s/4-3\beta/4+o(1).
$$

This is at most $0.428+o(1)$. Thus we can assume $\beta+a_1+a_2<s$ by the exclusion again.

Call an index large if $a_i\ge 2-2s=0.368$. Starting with $bh_1h_2$, multiplying in all the remaining small factors keeps the exponent below $s$. Indeed each step is too short to cross the excluded interval. Each remaining large factor has exponent at most $a_2<s/2$. At least three are needed after the first two, since $s+2(s/2)<2$. There are at most five large factors in total since $6(2-2s)>2$. Thus precisely the first five are large. Put

$$
\mu=\log_X\prod_{i>5}h_i,\qquad r_i=(a_i+\beta)/2\quad(1\le i\le5).
$$

We have
$$
\beta+\mu+a_1+a_2<s,\quad
a_2\ge(2-s)/3,\quad
(2-s)/6\le r_1\le (s-(2-s)/3)/2<0.211 .
\tag{5}
$$

The second inequality follows because $a_3+a_4+a_5\ge2-s$. If any of these five axes is bad, choose its order, two more of their orders and $b$ dividing the first norm. The corresponding subproduct with these three indices has exponent at least $3(2-2s)>1$. Thus it leaves $X^{o(1)}$ choices for $n$. By the estimate on $F$ the total exponent is at most $(1/2+2)\cdot 0.211+o(1)$.

## A bound for five angles

All five large axes may now be taken good. Fix $K=b\prod_{i>5}h_i$ and $b$. By (3) or its unrestricted version the number of such pairs is at most $X^{(\beta+\mu)/2+o(1)}$, since $b\mid K$. By (4) there are $\xi_i$ equal to $\omega$ or $\bar\omega$ with

$$
z\prod_{i=1}^5(m_i-\xi_i)=b^4(n-\omega),\qquad z\bar z=b^3K .
\tag{6}
$$

To see integrality, at each Eisenstein prime take the largest of the five factor valuations. It is at most the valuation of $n-\omega$. Each other valuation is at most that of $b$ by the pairwise norm gcds. Taking norms proves the second identity. There are only $X^{o(1)}$ choices for $z$ and the orientations.

Fix those choices. Put $f(x)=(2\pi)^{-1}\arg(x-\omega)$, taking the small negative argument for $x>0$. Equation (6) implies

$$
\left\|\sum_{i=1}^5 e_i f(m_i)-\theta\right\|_{\mathbf R/\mathbf Z}\ll X^{-1},
\tag{7}
$$

where $e_i\in\{-1,1\}$ and $\theta=-\arg(z)/(2\pi)$ are fixed. Each tuple determines at most one $n$ by (6).

Use dyadic intervals $[M_i,2M_i)$ for the $m_i$ with $M_i=X^{r_i+o(1)}$, $M=M_1\ge M_i$. Allow *all* integers in the first interval, keeping $b\mid v(m_i)$ in the other four intervals. Denote the resulting sets by $E_i$ and put

$$
S_i(j)=\sum_{m\in E_i}\exp(2\pi \mathrm i j f(m)),\qquad Q=M^4.
$$

Here $\mathrm i$ in the exponential denotes the imaginary unit. Since $M_i\gg b$ by (2), $|E_i|\le (M_i/b)X^{o(1)}$ for $i\ge2$. The normalized Fejér kernel
$$
Q^{-2}\left|\sum_{0\le k<Q}\exp(2\pi \mathrm i k x)\right|^2
$$
is nonnegative and at least $1/2$ on the range in (7) for large $X$, because $Q=o(X)$ by (5). Its Fourier coefficients are at most $1/Q$. Expanding and taking absolute values bounds the number of tuples by

$$
\frac{2}{Q}\sum_{|j|<Q}\prod_{i=1}^5 |S_i(j)|.
\tag{8}
$$

**The four restricted intervals.** For $i\ge2$,

$$
\frac1Q\sum_{|j|<Q}|S_i(j)|^4\ll X^{o(1)} |E_i|^2.
\tag{9}
$$

Indeed square the sum, grouping frequencies by $f(a)+f(c)$ modulo one. The associated Eisenstein product is $(ac-1)-(a+c+1)\omega$. Each equal argument specifies a single rational number $u/v=(ac-1)/(a+c+1)$ in lowest terms with $v>0$. The factorization

$$
(va-u)(vc-u)=u^2+uv+v^2
$$

gives at most $X^{o(1)}$ pairs per argument. Distinct arguments are separated modulo one by $\gg M_i^{-4}$, since two nonparallel Eisenstein vectors span area at least $\sqrt3/2$ and here have lengths $O(M_i^2)$. Opposite directions cannot occur since all the arguments are small.

For completeness, apply the one-dimensional additive large sieve to these distinct arguments with their multiplicities as coefficients. Here is the grid proof. Take an integer $L_0\asymp Q$, larger than $2Q$ and larger than the inverse separation. Write each argument as $(k+\eta)/L_0$ with $0\le\eta<1$ and distinct grid indices $k$ modulo $L_0$. In the sum over arguments with coefficients $c_x$ expand $\exp(2\pi \mathrm i j\eta/L_0)$ in powers. For degree $r$ the $\ell^2$ norm over $|j|<Q$ is at most

$$
\frac{\pi^r}{r!}\left(L_0\sum_x |c_x|^2\right)^{1/2}
$$

by discrete Fourier orthogonality on the grid, since $|\eta^r|\le1$. Sum over $r$ and square. The sum of squared multiplicities is at most $X^{o(1)}|E_i|^2$, proving (9).

**The unrestricted interval.** Uniformly for $M^{3/2}\le |j|\le M^4$,

$$
|S_1(j)|\ll M^{13/14}.
\tag{10}
$$

We detail the derivative estimate. For $r=2,3,4$ the $r$th derivative of $j f(x)$ has constant sign and magnitude comparable to $\lambda=|j|M^{-r-1}$ on $[M,2M]$. This follows by differentiating the convergent expansion of $\log(1-\omega/x)$ whose imaginary part begins with $-\sqrt3/(2x)$. For a sum with such second derivative the normalized bound, dividing by $M$, is $\ll\lambda^{1/2}+M^{-1}\lambda^{-1/2}$. Indeed discard the intervals where the first derivative lies within $\sqrt{\lambda}$ of an integer. They contain $O((1+M\lambda)(1+\lambda^{-1/2}))$ integers by monotonicity and the derivative bounds. On each remaining interval the sum is $O(\lambda^{-1/2})$ by summation by parts. The successive phase increments lie monotonically in one unit interval away from its ends by $\sqrt\lambda$, so the reciprocal of $\exp(2\pi i\,\cdot)-1$ on these increments has size and total variation $O(\lambda^{-1/2})$. Endpoints cost $O(1)$ per interval. The trivial bound suffices for $\lambda\ge1/16$.

For higher derivatives use the differencing inequality for a sum $S$ of unit phases over an interval of length at most $M$,

$$
(|S|/M)^2\ll H^{-1}+H^{-1}\sum_{h=1}^H |S_h|/M,\qquad 1\le H\le M ,
$$

where $S_h$ sums the phases differenced at shift $h$ over their common domain. This follows by extending the summands by zero, averaging $H$ translates and applying Cauchy–Schwarz before expanding. A bound of order $\lambda$ above and below in absolute value for a continuous $r$th derivative gives the same comparison to $h\lambda$ at order $r-1$ for the difference. For order three choose $H\asymp\lambda^{-1/3}$. The preceding second derivative estimate gives

$$
|S|/M\ll \lambda^{1/6}+M^{-1/2}\lambda^{-1/6}.
$$

For order four choose $H\asymp\lambda^{-1/7}$ and apply the order-three bound to obtain

$$
|S|/M\ll \lambda^{1/14}+M^{-1/4}\lambda^{-1/14}.
$$

These choices are used only with $\lambda$ between $M^{-3/2}$ and $M^{-1/2}$ up to constants, and the intermediate order-three estimates in the fourth derivative argument have the parameter between constant multiples of $M^{-3/2}$ and $M^{-6/7}$. Thus all shift lengths are admissible after rounding. Apply orders two, three and four respectively between successive breakpoints $M^{3/2}, M^{5/2}, M^{7/2}, M^4$. On the last interval $\lambda\le M^{-1}$, giving (10).

## Exponent calculation

Include the cost $X^{(\beta+\mu)/2+o(1)}$ of $K,b$ throughout. In (8) the frequencies $|j|<M^{3/2}$ cost, using the lengths and congruences alone, exponent

$$
(\beta+\mu)/2+\sum_{i=1}^5 r_i-4\beta-\tfrac52 r_1+o(1)
=1-\tfrac32\beta-\tfrac52 r_1+o(1),
$$

which is below $0.51$ by (5). Here $\sum r_i=1+2\beta-\mu/2+o(1)$ by (1).

For the other frequencies use (10) and Hölder's inequality with the four estimates (9). The exponent, up to $o(1)$, is at most

$$
\begin{aligned}
(\beta+\mu)/2+\tfrac{13}{14}r_1+\tfrac12\sum_{i=2}^5 (r_i-\beta)
&=\tfrac12-\tfrac12\beta+\tfrac14\mu+\tfrac37 r_1\\
&\le \tfrac12+\tfrac{s}{4}-\tfrac{a_1}{28}-\tfrac{a_2}{4}-\tfrac{15\beta}{28}\\
&\le \tfrac12+\tfrac{s}{4}-\tfrac{2(2-s)}{21}
<\tfrac{74}{125}.
\end{aligned}
$$

The inequalities use (5) and $a_1\ge a_2$. All dyadic and divisor losses are absorbed in $X^{o(1)}$. Summation over the dyadic ranges of $n$ proves the theorem.

## Method and sources

The arithmetic through (4) and the separation of two large factors are based on [Numerical multipliers of abelian planar difference sets](https://itsdavis.com/solved-conjectures/results/abelian-planar-difference-sets/), their [count at three](https://itsdavis.com/solved-conjectures/results/abelian-planar-difference-sets/counting/) and [noncyclic multiplier bound](https://itsdavis.com/solved-conjectures/results/abelian-planar-difference-sets/noncyclic/). The proof above includes the estimates it uses.

The fourth moment argument groups pairs by their total angle. Here the rational slope factorization controls the exact multiplicities, and the finite frequency range requires a separation estimate as well. The grid argument in (9) specializes [the GLn source's Automorphic.Fourth.Large.additive](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/GaussianModel/RankTwo/Automorphic/FourthMoment/LargeSieve/BesselAdditiveLargeSieve.lean#L100-L126) in dual form. The fifth interval allows derivative cancellation while all four other congruences are retained. No global reciprocity or zero-location result is required.
