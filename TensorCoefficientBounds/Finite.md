# A finite correction from the diagonal and integer cuts

Let $r=Q_3(n)$ be generic border subrank for the equal three-factor format over an algebraically closed field. We work with a parameter $0\le k\le1/10$ and put

$$
 L_k(x)=\frac{x^3-(3x-1)^3/12-k(1-x)^3}{3x}.
$$

Assume the following packet estimate. A finite probability distribution consists of packets of one, two or three present coordinates, nonnegative and summing to one per packet. Each row is present with probability $y>2/3$. Read the respective rows of three independent draws. The probability $H$ that all are present and sum to less than one satisfies

$$
 H\le (3y-1)^3/12+k(1-y)^3.                                      \tag{1}
$$

The [path argument](Path.md) proves this estimate for $k=445451/10616832$ and hence also for $k=1/10$. The argument below also applies to any smaller $k$ for which (1) is established.

**Theorem.** For every integer $s$ with $2r/3<s\le r$, writing $y=s/r$, one has

$$
 n\ge L_k(y)r^2+\frac{s}{2}+\frac13+\frac1{18y}.                    \tag{2}
$$

For every real $x\in[17/20,1]$ with $L_k'(x)\ge0$, one also has

$$
 n\ge L_k(x)r^2+\frac{xr}{2}+\frac13+\frac1{18x}.                   \tag{3}
$$

This includes the unique maximizer of $L_k$ on $[2/3,1]$. For example $k=1/10$, $x=6/7$ gives

$$
 n\ge \frac{6299}{52920}r^2+\frac37r+\frac{43}{108}.
$$

## 1. Integer cuts

Take the strict weight table in [the necessity argument](../ExactGenericBorderSubrank/Limits.md). Column sums vanish, only diagonal positions have total weight zero, and each row has distinct entries. Retain its $s$ smallest entries in each row. The number $N$ of strictly negative positions in that box satisfies

$$
 N\le 3ns-\frac32s(s+1)
$$

by the dimension bound for the three partial flags. Write $c$ for the **number** of fully retained columns. These give exactly the $c$ zero positions.

Choose thresholds $b_i$ strictly above the retained entries and strictly below any discarded entries in their respective rows. Since at least $3s-2r>0$ columns are fully retained, $B=\sum b_i>0$ by the zero column sums. In each column the entries $(b_i-w_i)/B$ sum to one and precisely the retained ones are positive. Normalize the retained entries to sum to one per column, yielding packets with masses $1/r$. Every positive position in the box contributes to $H$ because the normalization only decreases the retained entries. Thus

$$
 \frac{s^3-N-c}{r^3}\le H .
$$

We can further increase $H$ while retaining all the hypotheses of (1). Replace each full column by $\ell$ copies of equal mass $1/(r\ell)$, adding $(2u,-u,-u)$ for $u=\epsilon4^{-j}$ on copy $j$, $1\le j\le\ell$. The full entries are strictly positive and the original tests finite, so for sufficiently small $\epsilon>0$ all entries remain nonnegative and all previous strict successes persist. Three draws from copies of a single original full column originally summed to one. Conditional on three distinct copy indices, the largest perturbation determines the sign, and two of its three possible row assignments give success. This increases $H$ by at least

$$
 \frac{2c}{3r^3}\frac{\ell(\ell-1)(\ell-2)}{\ell^3}.
$$

Apply (1) to the perturbed packets and let $\ell$ tend to infinity. Combining the inequalities gives

$$
 3sL_k(y)r^2\le N+c/3,\qquad
 n\ge L_k(y)r^2+\frac{s+1}{2}-\frac{c}{9s}.
$$

Every column retained at least one entry. If $h$ counts columns with exactly two retained entries, counting entries beyond the first gives $2c+h=3s-r$. Substitution gives (2), with an additional nonnegative term $h/(18s)$ on its right.

## 2. Rounding

Direct differentiation gives

$$
 L_k'(x)=-5x/6+3/4-1/(36x^2)+k(1/x^2-3+2x)/3,
 \qquad
 L_k''(x)=-5/6+1/(18x^3)+(2k/3)(1-1/x^3).
$$

The second derivative is negative on $[2/3,1]$. The first derivative is positive at $17/20$ even for $k=0$, and negative at one. Moreover, on $[17/20,1]$,

$$
 L_k''(x)\ge -23/30-1/(90x^3)>-4/5 .
$$

For $x$ as in (3) choose $s=\lceil xr\rceil$, $\delta=s-xr\in[0,1)$. The right side of (2) exceeds or equals the right side of (3) by at least

$$
 -\frac25\delta^2+\frac{\delta}{2}-\frac{\delta}{18rx^2}\ge0 ,
$$

using Taylor's formula, $r\ge1$ and $1/(18x^2)<1/10$. This proves (3).
