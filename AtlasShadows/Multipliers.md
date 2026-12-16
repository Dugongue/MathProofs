# Fixed points of numerical multipliers of planar difference sets

Put $v(x)=x^2+x+1$. A planar difference set of order $n\ge2$ is a subset $D$ of size $n+1$ in an abelian group $G$ of size $v(n)$ such that every nonzero group element occurs exactly once as an ordered difference of its points. The numerical multiplier group $M$ consists of units modulo the exponent of $G$ which take $D$ to translates of itself.

**Theorem.** Suppose the numerical multiplier group is noncyclic. Pass, if necessary, to a planar difference set in a subgroup whose numerical multiplier group is noncyclic and whose order is minimal among such restrictions, retaining the original set as a candidate. We allow repeated restriction by fixed subgroups after normalization by translation. Use $G,D,n,M$ for the resulting example.

Let $P\subseteq M$ be elementary abelian of order $\ell^2$ for a prime $\ell$. On the primary components of $G$ where $P$ acts nontrivially, let $k$ be the number of different kernels. Write $|G^P|=v(d)$ with $d\ge0$. Then

$$
3\le k\le\ell+1,\qquad d\le k-2.
$$

In addition $\ell$ is odd. Thus the common fixed group has size at most $\ell^2-\ell+1$. If $d=1$ then $k$ is odd. If $d=1$ and $k=3$, the orders on the three larger fixed subgroups are all odd. Writing $c$ for the smallest of them, we have
$$
 c\equiv1\pmod{4\ell^2}.
$$

The same conclusions hold without descent for any $P$ whose $P$-fixed and line-fixed groups carrying planes of order at least two have cyclic **numerical Sylow 3** on the corresponding planes. Thus for a least example with noncyclic numerical Sylow 3 one may take $\ell=3$, with $P$ containing multiplication by $n$. For $n\equiv1\pmod3$ this gives three odd orders with $c\equiv1\pmod{36}$. The conclusions are necessary conditions. They leave the prime-power conjecture open, including the case of cyclic numerical multipliers.

The starting point is the December 2026 work of [OpenAI Codex for Cinna Davis](https://itsdavis.com/solved-conjectures/results/abelian-planar-difference-sets/) on three fixed subplanes, including its [counting argument](https://itsdavis.com/solved-conjectures/results/abelian-planar-difference-sets/counting/) and [decomposition for arbitrary primes](https://itsdavis.com/solved-conjectures/results/abelian-planar-difference-sets/noncyclic/). That work deduces cyclicity at three in a smallest counterexample whose order is not 1 modulo three. Below we obtain an extra parity restriction in the residue class 1. For arbitrary $\ell$ we retain the argument of the common Eisenstein divisor. This bounds the size of the common fixed subgroup and the number of kernels together.

## Fixed subgroups

We use the multiplier and common translate results in [Gordon, Theorems 2 and 3](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v1i1r6/pdf/). Every prime dividing $n$ is a multiplier, and we choose a translate invariant under all of $M$. In particular $n$ acts as a multiplier. On each primary component away from three it has order three even modulo the underlying prime, since $\gcd(n-1,v(n))=\gcd(3,n-1)$. If present, the 3-component has size three and $n$ acts trivially on it.

For any subgroup of multipliers the intersection of $D$ with its fixed group $H$ represents all nonzero differences there, by uniqueness. If $|H|>1$ it has size $m+1$ with $|H|=v(m)$ and $m\ge1$. If $H$ is proper, then $m^2\le n$. Indeed each other coset contains at most one point, so $n-m\le v(n)/v(m)-1$, giving this inequality on cancellation.

Each nontrivial action of $P$ on a primary component has cyclic image of order $\ell$, as units modulo an odd prime power are cyclic. Its kernel is a line in $P$. Label the occurring lines by $i=1,\ldots,k$. Write $U=G^P$, $U_i$ for the fixed group of line $i$, $b=|U|=v(d)$, $v(m_i)=|U_i|=bh_i$. On each component the associated line fixes the entire component, and the other lines fix exactly what $P$ fixes there. This gives

$$
v(n)=b\prod_i h_i,\qquad h_i>1,\qquad \gcd(h_i,h_j)=1\quad(i\ne j).
$$

The $m_i$ are distinct, with $d^2\le m_i\le\sqrt n$. We call $D\cap U_i$ the axis of order $m_i$.

We recall why $k\ge3$. Faithfulness gives at least two lines. For just two, the two groups of components can be moved independently. A point moved in both gives four distinct orbit points with two identical ordered differences. Thus every point lies in $U_1$ or $U_2$. Let $s=|D\cap U|$ and let $r,t$ count their respective points outside $U$. Both are positive multiples of $\ell$. Counting nonzero differences within the common group, on each axis outside it, then outside both axes gives $b=s(s-1)+1$ and

$$
 b(h_1-1)=r(r+2s-1),\qquad b(h_2-1)=t(t+2s-1),\qquad
 b(h_1-1)(h_2-1)=2rt.
$$

Thus $(r+2s-1)(t+2s-1)=2b$. For $s\ge1$ the left side is too large. For $s=0$ it is odd when $\ell=2$ and at least four otherwise.

## Orientation

Let $\omega=(-1+\sqrt{-3})/2$. Suppose every axis of order at least two has cyclic numerical Sylow 3. If $d\ge2$ assume the same for the set on $U$. Then there are $\alpha_i,\delta\in\{\omega,\bar\omega\}$ and a unit $\epsilon$ of the Eisenstein integers with

$$
\prod_i (m_i-\alpha_i)=\epsilon(n-\omega)(d-\delta)^{k-1}. \tag{1}
$$

Indeed $n$ restricts to a multiplier on each axis. For $m_i\ge2$ both $n$ and $m_i$ give order-three multipliers there, hence one equals the other or its inverse. This gives $n\equiv m_i$ or $-1-m_i$ modulo $v(m_i)$. To justify the full modulus even for noncyclic point groups, the agreement holds at every prime and lifts uniquely for roots of $v$ away from three. At three the modulus has valuation at most one. For $m_i=1$ the congruence follows from $3\mid v(n)$. Therefore $m_i-\alpha_i$ divides $n-\omega$ for the corresponding orientation. Likewise $d-\delta$ divides $n-\omega$ (a unit suffices for $d=0$).

Away from three, each prime dividing $v(n)$ splits, and only one of its conjugate primes divides $n-\omega$ since the difference from its conjugate has norm three. At three there is only one prime up to associates. The norms on the two sides coincide by the fixed group product. Unique factorization gives (1).

## Three axes over a group of size three

Assume $k=3$ and $b=3$, still with the cyclicity hypotheses of (1). Since $(1-\omega)^2$ is an associate of 3, the right side of (1) is an associate of $b(n-\omega)$. Each $m_i\ge4$, since $3\mid v(m_i)$ and $U_i$ properly contains $U$. Conjugate if necessary so at least two factors on the left use $\omega$. The unit relative to $b(n-\omega)$ or $b(n-\bar\omega)$ is 1. In fact with $\theta(x)=\arctan(\sqrt3/(2x+1))$ the argument discrepancy is bounded by $\theta(2)+\theta(3)+\theta(4)+\theta(16)<\pi/3$ using $n\ge\max_i m_i^2$.

Three identical orientations give a coefficient of $\omega$ of magnitude greater than $b$. Hence the left side is

$$
(a-\omega)(e-\omega)(c-\bar\omega).
$$

Its coefficient of $\omega$ is $ae-1-c(a+e+1)$ and must be $\pm b$. The orders $a,e,c$ are all 1 modulo three, giving coefficient $-3$ modulo nine. Thus

$$
 ae=c(a+e+1)+1-b,\qquad
 bn=ae(c+1)+a+e-c. \tag{2}
$$

The second equality follows by the constant coefficient. Both $a,e$ exceed $c$, since $(a-c)e=c(a+1)+1-b>0$ and similarly for $e-c$.

### The parity obstruction when $b=3$

First $n$ is odd. Here is a short version of the fixed-point argument for this case. If $n$ were even, the multiplier 2 would have even order as it acts by negation on $U$ of size three. Take an involution in its cyclic group. On a plane of order $q$ where it acts nontrivially, decompose the point group into fixed and negated parts $F,T$ (the group has odd order). Every nonzero element of $T$ has its unique representing pair exchanged by the involution. Conversely each moved point gives such a difference with its image. Writing $u=|D_q\cap F|-1$ for the invariant plane set $D_q$, one gets $|T|-1=q-u$ and $v(q)=v(u)(q-u+1)$. Cancellation gives $q=u^2$, $u\ge2$.

The same involution calculation excludes $\ell=2$ in the general theorem, independently of $b$. Indeed for $\ell=2$ the distinct lines occurring as kernels would each fix a group of the same size $v(\sqrt n)$, against distinctness of the $m_i$.

Return to $b=3$ and suppose as above that $n$ is even. To cover either action of the involution on $U$, put
$$
R(t)=v(t)/\sqrt{v(t^2)}=\sqrt{v(t)/v(-t)}.
$$
This decreases strictly to 1 for $t\ge2$. Write $n=t^2$, let $u_i$ denote the fixed group **size** on each axis, and $u_0$ the fixed size on $U$. Comparing primary components before and after taking fixed groups gives
$$
\prod_i \frac{u_i}{\sqrt{v(m_i)}}=\frac{u_0^2}{3} R(t).
$$
Each factor is either $\sqrt{v(m_i)}$ or $R(\sqrt{m_i})$, hence exceeds $R(t)$. This excludes $u_0=1$. For $u_0=3$, on every moved axis the square root of the order is 1 modulo three, so at least four. If all axes move, the product is at most $R(4)^3<3$. Otherwise it is at least $\sqrt{21}>3R(4)\ge3R(t)$ since $t\ge\max m_i$. Both contradict the equality.

Now any **even** axis order must be a square, since 2 acts as a multiplier on that axis by the multiplier theorem and has even order there modulo three. The involution argument just given applies to a translate normalized for that axis, independently of the ambient plane. In particular every axis order is odd or divisible by four. If $c$ were even, (2) would force at least one of $a,e$ to be even. Reducing $ae=c(a+e+1)-2$ modulo four would give $0=-2$, impossible. Thus $c$ is odd. The second equality of (2) and oddness of $n$ now give $a\equiv e\pmod2$. The first equality forces them both odd.

Set $A=(a-1)/3$, $B=(e-1)/3$, $C=(c-1)/3$. Then
$$
AB=C(A+B+1).
$$
Both $A,B$ are even, so $C$ is divisible by four. Moreover $m_i-1$ counts points of the axis off $U$. Those points have orbits of size $\ell$ under $P$, so for $\ell\ne3$ the numbers $A,B$ are multiples of $\ell$, giving $\ell^2\mid C$.

If $\ell=3$, a point outside the three axes is moved by every nonidentity element of $P$. Indeed the fixed group of a line not occurring as a kernel is just $U$. Hence the number $w$ of such points is divisible by nine. Counting the union of the axes and using (2) yields
$$
 w=n-a-e-c+2
 =(c-1)\left((c+2)(a+e+1)/3-2\right).
$$
The parenthesis is prime to three, giving $9\mid c-1$. Together these facts prove the asserted congruence.

## Bounding the common fixed group

For $d=1$ and $k\ge4$ we have $\ell\ge3$. The numbers $m_i-1$ are positive multiples of $\ell$ by the same orbit argument. In increasing order $m_i\ge1+i\ell$. Also $n\ge (1+k\ell)^2$. The total angle satisfies
$$
 \sum_i\theta(m_i)+\theta(n)
 <\frac{\sqrt3}{2}\left(\frac{H_{\ell+1}}{\ell}+\frac{1}{(1+k\ell)^2}\right)
$$
with $H_j=\sum_{i=1}^j 1/i$. For $\ell\ge5$ this is below $\pi/6$ since $H_{\ell+1}/\ell$ decreases. For $\ell=3$ the sharper estimates $m_i\ge 1+3i$ and $1/(2m_i+1)\le1/(6i+3)$ give the same conclusion by summing through $i=4$. As $1-\delta$ has argument $\pm\pi/6$ and units have argument in $(\pi/3)\mathbb Z$, equation (1) excludes even $k$.

Now suppose $d\ge2$ and $3\le k\le d+1$. Put
$$
 E=\sum_i\theta(m_i)+\theta(n),\qquad T=(k-1)\theta(d).
$$
We show $E<T$ and $E+T<\pi/3$. This makes (1) impossible for either choice of $\delta$ and any unit. We use
$$
\frac{1}{2x+2}<\frac{\theta(x)}{\sqrt3}<\frac{1}{2x+1}\qquad(x\ge2),
$$
from $u-u^3/3<\arctan u<u$ for positive $u$.

For $d\ge3$, using $m_i\ge d^2$ and $n\ge d^4$ gives
$$
 \frac{E}{\sqrt3}<\frac{k}{2d^2+1}+\frac{1}{2d^4+1}
 <\frac{k-1}{2d+2}<\frac{T}{\sqrt3}.
$$
For the middle inequality, divide by $k-1$ and use $k/(k-1)\le3/2$ and $1/(k-1)\le1/2$, then $(d+1)(3/(2d^2)+1/(2d^4))<1$ for $d\ge3$.

For $d\ge4$ the other estimate follows from
$$
\frac{E+T}{\sqrt3}
 <\frac{d}{2d+1}+\frac{d+1}{2d^2+1}+\frac{1}{2d^4+1}
 \le \frac12+\frac{5/8-2/9}{d}+\frac{1}{2d^4}
 <\frac{\pi}{3\sqrt3}.
$$
The final comparison already holds at four, using $\pi>3.14$ and $\sqrt3<1.733$.

At $d=3$ the distinct $m_i$ must be 3 or 9 modulo 13 since $13\mid v(m_i)$. Thus lower bounds in order are $9,16,22,29$ up to $k\le4$. We obtain
$$
(E+T)/\sqrt3 <3/7+1/19+1/33+1/45+1/59+1/163<\pi/(3\sqrt3).
$$
At $d=2$ we have $k=3$, and the roots modulo seven give lower bounds $4,9,11$. Therefore
$$
 E/\sqrt3<1/9+1/19+1/23+1/243<1/3<T/\sqrt3.
$$
Using $\arctan u<u-u^3/3+u^5/5$ at $u=\sqrt3/5$ gives
$$
(E+T)/\sqrt3 <1/9+1/19+1/23+1/243+2(1/5-1/125+9/15625)
 <\pi/(3\sqrt3).
$$
This proves the bound.

Finally if the Sylow 3-subgroup is noncyclic, an elementary abelian subgroup of order nine can be chosen containing $n$ since $n$ has order three modulo the exponent. Its own line cannot be a kernel on any nontrivially acted-upon component. Thus $k=3$, and $U$ is exactly the 3-component, since the scalar units at three have order two here. The argument applies at the least such order because restriction to a proper fixed subgroup gives a smaller plane.

[Verification listing](Checks.md) checks the rational angle comparisons, the coefficient identities and the residue obstruction. These finite tests are independent of the existence of any counterexample.

[Back to overview](README.md)
