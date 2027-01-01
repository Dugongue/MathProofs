# Exact maximal order for bounded partitions below the square

For integers $\ell\ge2$ and $\ell\le k\le\ell^2-1$, let $b(n)$ count representations of $n$ in powers of $\ell$ with digits in $[0,k]$. We answer [Question 4.19 of *Growth Exponents of Bounded ℓ-ary Partition Functions*, Hexagon 2612.07617v2](https://hexagonmath.org/pdf/2612.07617v2#page=21) and disprove Conjecture 4.18 there. Words are written most significant digit first.

## Formula

Write $k=a\ell+r$, $0\le r<\ell$, and put

$$
c=\min(r+1,a+1),\quad
\rho=\frac{a+\sqrt{a^2+4c}}2,\quad
\alpha=\log_\ell\rho,\quad
C=\frac{\rho+1}{\sqrt{a^2+4c}}.
$$

Set $\kappa=a\ell/(\ell-1)$ if $r\ge a$, and $\kappa=\ell(a\ell+r)/(\ell^2-1)$ otherwise. Write $K=C/\kappa^\alpha$, as in Proposition 4.17 of the paper.

**Theorem.** If $r\ge a-1$, then $\limsup_{n\to\infty}b(n)/n^\alpha=K$. If $r\le a-2$, put

$$
h=a-1,\qquad H=\frac{h\ell}{\ell-1},\qquad J=\frac{h}{\rho-1},\qquad
R_j=\frac{J+(1-J)\rho^{-j}}{(H+(\kappa-H)\ell^{-j})^\alpha}.
$$

Then

$$
\limsup_{n\to\infty}\frac{b(n)}{n^\alpha}
=C\max\{R_{\lfloor z\rfloor},R_{\lceil z\rceil}\},\qquad
z=\max\left\{0,\frac{\log\big((\kappa-H)J/(H(1-J))\big)}{\log(\ell/\rho)}\right\}.
$$

In this second case an extremizing sequence uses $j$ leading copies of $a-1$, followed by arbitrarily many repetitions of the pair $a,r$, then a final zero. Here $j$ is the better of the two displayed indices. The limsup equals $K$ precisely when

$$
\frac a\rho\le \left(\frac{a-1+\kappa/\ell}{\kappa}\right)^\alpha
\qquad (r\le a-2).
$$

For any fixed $a\ge2$ and $0\le r\le a-2$ this holds for all sufficiently large bases. Indeed the left side is fixed and strictly below one, while $\kappa\to a$ and $\alpha\to0$. In particular the proposed necessity of $r\ge a-1$ fails for infinitely many caps, already with $k=2\ell$.

## Carry bounds and the leading digit

We give the needed version of the maximum recurrence of Dumont, Sidorov and Thomas, cited in Section 4 of the Hexagon paper. We keep the contribution of each possible carry separately.

For specified low target digits, start at carry zero. At a target digit $e$, an incoming carry $s$ and chosen digit $d\in[0,k]$ give outgoing carry $t$ when $s+d=e+\ell t$. The outgoing carries are consecutive, each occurring once. Their number is $a+1$ if $(e-s)\bmod\ell\le r$ and $a$ otherwise. Call the former case long. Let $T_i$ count paths after $i$ digits, with no final carry condition. Among the children of any path at most $c$ are long for the following digit, since the children occupy at most $a+1\le\ell$ consecutive residues. Thus

$$
T_i\le y_i,\qquad y_0=1,\quad y_1=a+1,\quad
y_{i+2}=a y_{i+1}+c y_i.
$$

Indeed $T_{i+2}\le aT_{i+1}+cT_i$. Solving the recurrence gives $y_i/\rho^i\to C$, since the second root $a-\rho$ has smaller modulus.

For $n=d\ell^m+u$, $0\le d<\ell$, $0\le u<\ell^m$, $m\ge1$, completion through the top digit requires exactly that the carry be at most $d$. Every such path has one completion. The zero carry contributes $b(u)$, and every positive carry has at most $T_{m-1}$ paths. Hence

$$
b(n)\le y_m,\qquad b(n)\le d y_{m-1}+b(u). \tag{1}
$$

The second inequality keeps the dependence on the leading digit that is lost by taking a window maximum.

## Two evaluations of one word

For an infinite digit word $v=d_0d_1\cdots$ define

$$
X(v)=\sum_{i\ge0}d_i\ell^{-i},\qquad
Y(v)=\sum_{i\ge0}d_i\rho^{-i-1}.
$$

If $r\ge a$, allow arbitrary concatenations of single digits $0,\ldots,a$. If $r<a$, allow single digits $0,\ldots,a-1$ and pairs $(a,i)$ with $0\le i\le r$. Let $v_*$ be the constant word $a$ in the first case and the repeated pair $(a,r)$ in the second. Geometric summation gives $X(v_*)=\kappa$ and $Y(v_*)=1$.

We claim

$$
\limsup_{n\to\infty} b(n)/n^\alpha
\le C\max_{v\ne0}\frac{Y(v)}{X(v)^\alpha}, \tag{2}
$$

where the maximum runs over allowed words. Removing initial zeros preserves the quotient, so compactness on words with positive leading digit gives a maximum.

Take a sequence approaching the limsup. By passage to a subsequence its ordinary expansions of length $m+1$ stabilize in every fixed leading position, giving an infinite word $v$ with $n/\ell^m\to X(v)>0$. If $v$ parses into allowed blocks, apply the second inequality of (1) to the first $q$ digits, then the first to the rest. After division by $C\rho^m$ the limiting upper bound is the first $q$ terms of $Y(v)$ plus $\rho^{-q}$. Let $q$ tend to infinity.

Otherwise stop just before the first illegal block. Replace the suffix there by $v_*$, obtaining an allowed word $v'$. The old suffix starts with a digit greater than $a$, or with $a$ followed by a digit greater than $r$ in the paired case. Thus $X(v')\le X(v)$ by ordinary base order. Applying (1) up to that stopping position and bounding the entire remaining suffix by its window maximum gives exactly $Y(v')$ as the limiting upper bound after the same normalization. This proves (2).

## Which words maximize the quotient?

First suppose $\rho<\ell$. Take a maximizing word with positive first digit, write $X,Y$ for its two evaluations and put $\lambda=\alpha Y/X$. It maximizes $Y(v)-\lambda X(v)$ as well. Indeed $Y(v)\le Y(X(v)/X)^\alpha$ and the concave power is bounded above by its tangent at $X$. This includes the zero word. The digit weights of the linear functional are

$$
w_i=\rho^{-i-1}-\lambda\ell^{-i}.
$$

We must have $w_0\ge0$, since changing the leading digit to zero preserves legality even if the leading block was a pair. All later weights are strictly positive. A tie for the linear maximum still gives a quotient maximizer whenever the word is nonzero, by the same tangent inequality.

For $r\ge a$ we can therefore take $v_*$. For $r<a$ put $h=a-1$. We may choose every single digit equal to $h$ and every pair equal to $(a,r)$. Relative to all single digits $h$, a pair starting at $i$ gains

$$
g_i=w_i-(h-r)w_{i+1}
=A\rho^{-i}-B\ell^{-i},\qquad
A=\frac{1-(h-r)/\rho}{\rho},\quad B=\lambda(1-(h-r)/\ell).
$$

Both constants are positive. A maximizing choice has infinitely many pairs since the gains are eventually positive. Consider any pair at $i$ followed by a single digit. Moving that pair one step right gives $g_i\ge g_{i+1}$ by optimality. The formula for $g_i$ then implies that $g_{i+1},g_{i+2},\ldots$ are strictly decreasing. Indeed the negative term in $g_t-g_{t+1}$ decays faster than the positive one.

There can thus be no gap between consecutive pairs. If there were a gap, moving the next pair one step left into it would strictly increase the gain. Consequently a maximizing word consists of $j$ copies of $h$ followed by $v_*$. For $a=1$ the initial zeros can be removed. For $a\ge2$ the quotient of this word is exactly $R_j$, using the same definitions also for $r=a-1$.

If $\rho=\ell$ we have $a=r=\ell-1$, and all words have $Y=X/\ell$. Thus $v_*$ again suffices.

## Optimizing the length of the initial run

For $r<a$ and $a\ge2$ we have $0<J<1$ and $0<H<\kappa$. At $t=\ell^{-j}$ the quotient is

$$
\frac{J+(1-J)t^\alpha}{(H+(\kappa-H)t)^\alpha}.
$$

Its derivative has the sign of $H(1-J)t^{\alpha-1}-(\kappa-H)J$. Thus the sequence is unimodal, with its maximum at one of the two indices stated in the theorem. In particular $R_0$ is maximal if and only if $R_1\le R_0$, which gives the claimed criterion.

For $r=a-1$ we check that criterion directly. Here

$$
\frac{h+\kappa/\ell}{\kappa}=\frac{r\ell+a}{a\ell+r},
\qquad
\frac{r\rho+a}{a\rho+r}=\frac a\rho
$$

by $\rho^2=a\rho+a$. The function $f(t)=\log((a e^t+r)/(r e^t+a))$ is concave on $t\ge0$ and vanishes at zero. Indeed its derivative is $(a^2-r^2)/(a^2+r^2+ar(e^t+e^{-t}))$. Thus $f(\log\rho)\ge\alpha f(\log\ell)$, exactly the required inequality. Only $j=0$ is needed in this case.

## Equality in the carry bounds

It remains to realize the maximizing words. For $r\ge a$ use $m$ copies of $a$ followed by zero. Every step from the bottom zero onward is long, and the carries stay in $[0,a]$. The leading $a$ accepts every carry, giving $y_m$ paths through the lower $m$ digits.

For $r<a$ start with the finite word $(a,r)^q0$ for $q\ge1$. Read from the bottom. The digit zero first gives one path to each carry in $[0,a]$. At target $r$ the long incoming states are $0,\ldots,r$ and at target $a$ they are $a-r,\ldots,a$. At either digit all outgoing states stay in $[0,a]$. Every parent sends a child to each state $1,\ldots,a-1$. At target $r$ every parent also sends one to $a$, and at target $a$ every parent sends one to zero. These facts follow from $s+d=e+\ell t$. Therefore each successive set of long states has exactly $c$ children from every grandparent. The totals equal $y_i$ throughout, and the top digit accepts all carries below it.

When $r\le a-2$, prepend $j$ copies of $h=a-1$. Each such target has long states $h-r,\ldots,h$ entirely inside $[1,a-1]$, and still sends a child from every parent to every interior state, with no carry above $a$. Thus the path totals remain maximal. For each leading $h$ the second inequality of (1) is an equality, since each positive carry at most $h$ occurs once per parent. Removing the $j$ leading digits in succession shows that $b(n)/(C\rho^{2q+j})$ tends to $Y(h^j v_*)$ while $n/\ell^{2q+j}$ tends to $X(h^j v_*)$. This proves equality in (2) and completes the proof.
