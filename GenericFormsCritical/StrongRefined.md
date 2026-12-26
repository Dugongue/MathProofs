# A refined count for strong Lefschetz maps

Keep the setting of [Strong Lefschetz in every characteristic](Strong.md). Put $m=n-1=s+1\ge2$, $N(j)=\binom{j+m-1}{m-1}$ and $P(j)=\binom{j+m}{m}$ for $j\ge0$, both zero otherwise. Define $H(0)=0$. For $v\ge1$ let $H(v)$ be the least nonnegative integer $h$ satisfying
$$
 v(m-2h)\le h(h-1).
$$
Thus
$$
 H(v)=\left\lceil\tfrac12-v+\sqrt{v^2+(m-1)v+\tfrac14}\right\rceil.
$$
This function increases weakly to $c=\lceil m/2\rceil$ and equals $c$ for $v\ge m^2$, since every $h<c$ has $m-2h\ge1$ and $h(h-1)<m^2$.

**Theorem.** For every infinite field, every degree $d\ge1$ and every fixed nonzero linear form $x$, the quotient in $n$ variables by $r$ general forms of degree $d$ has the strong Lefschetz property with element $x$ whenever
$$
 r\ge C_m=\max_{0\le w\le m^2}
 \frac{P(2w+1+H(w+1))}{P(w)}.
$$
The sufficient count has the following asymptotics along the two parity classes as $m\to\infty$,
$$
 C_m=2^m\left(1+\frac{\gamma_m+o(1)}{m}\right),
 \qquad
 \gamma_m=\begin{cases}
 4 & m\text{ even},\\
 9/2 & m\text{ odd}.
 \end{cases}
$$
These constants describe this numerical bound. They make no assertion about the smallest generator count giving strong Lefschetz.

## Proof of the rank assertion

The displayed maximum is unchanged if taken over every integer $w\ge0$. Indeed for $w\ge m^2$ the padding $1+H(w+1)=1+c$ is fixed and the [scalar test](AllDegrees.md) in dimension parameter $m$ makes the ratio decreasing to $2^m$. In particular $C_m\ge2^m$.

Take the notation $T=d+e$, $h=d-e$ of [the filtered pairing proof](Strong.md). As there, the quotient vanishes from $2d-1$ on by [the full-series theorem](AllDegrees.md). In the remaining range $d\le T<2d$, if $h<H(e)$ then $e(m-2h)>h(h-1)$. This also violates the scalar test $e(m+1-2h)\le h(h-1)$ in the ambient ring. Consequently $P(T)/P(e)<2^m$, so the quotient already vanishes at $T$.

Assume $h\ge H(e)$, and fix $1\le a\le T$. For layers $0\le b<a$ use the eligible intervals
$$
 J_b=\{i:0\le i\le\min(e,b),\quad h+2i-b\ge H(e-i)\}.
$$
Because $H$ is nondecreasing, the inequality specifies a terminal interval of indices inside the given range. Its upper endpoint $\min(e,b)$ always belongs. If $b\le e$ this follows from $h+b\ge H(e)$, and otherwise from $T-b\ge0=H(0)$.

In the layer argument the two degrees on reducing modulo $x$ are $E=e-i$ and $D=d-b+i$. The condition $D-E\ge H(E)$ is exactly sufficient for the normalized product estimate in $s+1$ variables by the scalar-test case of [the downset bound](AllDegrees.md). This includes $E=0$ directly. Thus the filtered rank and dimension estimates (2) and (3) of [Strong](Strong.md) still apply.

To prove its interval comparison (4), take $u_i=N(e-i)$ for $0\le i\le I=\min(e,a-1)$ and $v_b=N(T-b)$ for $0\le b<a$. Let $L=\max(C_m,\sum_b v_b/\sum_i u_i)$. Intervals starting at zero are handled by the increasing ratios $v_i/u_i$ as before. Consider $[p,q]\subseteq[0,I]$ with $p>0$ and write $w=e-p$, $z=e-q$, $F=2w+1+H(w+1)$. If $J_b\subseteq[p,q]$, then $p-1$ fails the eligibility inequality, so $T-b\le F$. Also $b\le q$ when $z>0$ since $\min(e,b)\le q<e$. The sum of the contributing $v_b$ is therefore at most $P(F)$ for $z=0$, and at most $P(F)-P(d+z-1)$ for $z>0$ provided there is any contribution. The denominator $\sum_{i=p}^q u_i$ is $P(w)-P(z-1)$.

When $z=0$ the ratio is at most $C_m$ immediately, including $w=0$. When $z>0$ we have
$$
 d=e+h\ge w+1+H(w+1)=F-w.
$$
Since $P(j+D)/P(j)$ decreases weakly in $j$ for fixed $D\ge0$ by the product formula,
$$
 \frac{P(d+z-1)}{P(z-1)}\ge\frac{P(F)}{P(w)}.
$$
Subtracting these terms from the two sums therefore leaves their ratio at most $P(F)/P(w)\le C_m$. This proves the interval comparison. The same integration over level sets now gives the affine stratum bound $Lk_*$, and the incidence argument in [Strong](Strong.md) proves all the asserted ranks.

## Asymptotics of the sufficient count

Write
$$
 D_m(w)=\log\frac{P(2w+1+H(w+1))}{2^m P(w)}.
$$
All logarithms are natural. We first exclude bounded $w/m$ from the maximum. Along any sequence with $w/m\to\alpha\in[0,\infty)$ the formula for $H$ gives $H(w+1)/m\to b=\sqrt{\alpha^2+\alpha}-\alpha$. By Stirling's formula,
$$
 D_m(w)/m\longrightarrow
 \Phi(2\alpha+b)-\Phi(\alpha)-\log2,\qquad
 \Phi(y)=(1+y)\log(1+y)-y\log y,
$$
using $0\log0=0$. This includes $w=0$ by the same factorial formula with $0!=1$. The limit is strictly negative. For $\alpha=0$ this is immediate. Otherwise hold $b$ fixed and differentiate $\Phi(2x+b)-\Phi(x)$. Its derivative is positive exactly when
$$
 (1+1/(2x+b))^2>1+1/x,
 \qquad\text{equivalently}\qquad x(1-2b)>b^2.
$$
Equality holds at $x=\alpha$ and $b<1/2$, so the function increases strictly thereafter to $\log2$. Since $C_m\ge2^m$, any maximizing sequence must have $w/m\to\infty$.

For $w/m\to\infty$ write $H(w+1)=m/2+\delta$ and $y=m^2/(8w)$. Expansion of the square root, before rounding up, gives
$$
 \tfrac12-(w+1)+\sqrt{(w+1)^2+(m-1)(w+1)+\tfrac14}
 =m/2-y+O(m/w+m^3/w^2).
$$
In particular $|\delta|=O(1+m^2/w)$ and $\delta\le 1-y+O(m/w+m^3/w^2)$. The product formula gives
$$
 D_m(w)=\sum_{j=1}^m\log\left(1+\frac{A_j}{2(w+j)}\right),
 \qquad A_j=m/2+\delta+1-j.
$$
Taylor expansion, uniformly for $m/w$ sufficiently small, gives
$$
 D_m(w)=\frac{m(\delta+1/2)}{2w}
       +\frac{m^3}{32w^2}
       +O\left(\frac{m^2}{w^2}+\frac{m^4}{w^3}\right).
$$
Indeed the second-order terms are $-\sum_j j A_j/(2w^2)-\sum_j A_j^2/(8w^2)$. Replacing $A_j$ there by $m/2-j$ costs $O(m^2(1+|\delta|)/w^2)$ because $|\delta|=O(m)$. The resulting two sums contribute $m^3/(24w^2)-m^3/(96w^2)+O(m^2/w^2)$. The cubic remainders sum to $O(m^4/w^3)$.

It follows that
$$
 mD_m(w)=4y(\delta+1/2)+2y^2+O((y^2+y^3)/m)
 \le 6y-2y^2+O((y^2+y^3)/m).
$$
Since $y/m\to0$, a maximizing sequence cannot have an unbounded subsequence tending to infinity in $y$. Thus $y$ is bounded at the maximum, and all the errors in this last display vanish.

Work on either fixed parity class of $m$. Pass to any convergent subsequence of the maximizing $y$, with limit $Y$, and then to one on which $\delta$ is constant, say $\Delta$. This is possible since $\delta$ is bounded and belongs to $\mathbb Z$ for even $m$ and $\mathbb Z+1/2$ for odd $m$. The rounding rule implies
$$
 0\le Y,\qquad -\Delta\le Y\le1-\Delta.
$$
The limiting value $4Y(\Delta+1/2)+2Y^2$ is convex in $Y$ with $\Delta$ fixed. At the zero endpoint if present it vanishes. At $Y=-\Delta$ it is $2Y-2Y^2\le1/2$, and at $Y=1-\Delta$ it is $6Y-2Y^2$. The last expression has maximum $4$ on nonnegative integers and $9/2$ on nonnegative half-integers of the form $j+1/2$. This proves the two upper bounds.

For matching lower bounds take a fixed $0<\epsilon<1/4$ and $w=\lfloor m^2/(8Y)\rfloor$, with $Y=1-\epsilon$ for even $m$ and $Y=3/2-\epsilon$ for odd $m$. These indices are within the finite maximum for large $m$. The unrounded expansion gives $\delta=0$ eventually in the even case and $\delta=-1/2$ eventually in the odd case. Sending $m$ to infinity in its parity class and then $\epsilon$ to zero yields $4$ and $9/2$ respectively for the lower bounds on $m\log(C_m/2^m)$. Exponentiation proves the formula. $\square$