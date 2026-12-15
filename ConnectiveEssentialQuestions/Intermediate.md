# Equal frame compressions at every intermediate dimension

A frame $W: \mathbb C^d\to\mathbb C^r$ is a linear isometry. Consider recovering a Hermitian matrix $X$ up to a scalar matrix from differences of its compressions $W_i^*XW_i$.

**Theorem.** Fix $k\ge3$ and $1\le d\le r$. The following are equivalent.

1. Some $k$ frames identify $X$ up to scalars.
2. Generic $k$ frames identify $X$ up to scalars.
3. $r^2-1\le(k-1)d^2$.

This gives every intermediate dimension up to the sharp bound. Attainability at the largest dimension does not by itself prove this, because projecting the frames to a smaller space need not preserve isometry. The theorem applies also to general complex matrices by taking Hermitian and skew-Hermitian parts.

The count of $k-1$ Hermitian differences gives necessity. Existence implies genericity by a nonzero maximal minor on the connected real analytic product of complex frame manifolds. Its zero set is semialgebraic with empty interior and therefore has smaller dimension. Connectivity follows by completing each frame to a unitary and joining that unitary to the identity via its spectral decomposition. If $r=d$ use the identity, a diagonal unitary with distinct entries, and the cyclic shift. Commuting with the last two forces a matrix to be scalar.

## A single multiplicity inequality

Now suppose $r>d$ and put $p=r-d$. Use the fiber bound from Section 1 of *Sharp simultaneous compression with any number of frames*. Recall its exact consequence. Let $X$ be nonscalar with eigenvalue multiplicities $q_1,\ldots,q_m$, and let $b_j$ be the multiplicity of the corresponding eigenvalue in the common compression, possibly zero. For fixed $X$ the codimension of equal compressions in this stratum is at least
$$
 (k-1)d^2-\sum_j D_j,\qquad
 D_j=\frac{k}{4}(b_j+q_j-p)_+^2-b_j^2 .
$$
The bound uses only the one-frame fiber and the dimension of the set of common compressions. It is valid for arbitrary $r\ge d$ and any positive number of frames. Also $|b_j-q_j|\le p$, since intersecting the full eigenspace with the frame loses at most $p$ dimensions, and the compression eigenspace maps under the full shifted matrix into the $p$-dimensional complement.

The normalized nonscalar stratum has dimension $r^2-\sum_j q_j^2+m-2$ after imposing trace zero and Frobenius norm one. Thus it suffices to prove
$$
 \sum_j (D_j-q_j^2+1)\le S,\qquad S=(k-1)d^2-r^2+1\ge0. \tag{1}
$$
Indeed then the codimension strictly exceeds the normalized dimension. The incidence and its projection to the frames have smaller dimension, and there are finitely many strata. It is enough to treat the least $k\ge3$ satisfying the count, since extra frames can be appended.

## Four or more frames

Here $r^2>2d^2+1$ by minimality. Set $q=q_j$. Since $k\ge4$, the expression for $D_j$ as a function of $b_j$ is convex on the part of $[0,d]$ where $b_j+q-p\ge0$. The remaining part gives nonpositive values. At the left endpoint of the convex interval the value is nonpositive or the derivative is already nonnegative. Consequently
$$
 D_j-q^2+1\le\max\{1-q^2,\ \Phi(q)\},\qquad
 \Phi(q)=\tfrac k4(q+2d-r)_+^2-d^2-q^2+1 .
$$
Set $q_0=\max(0,r-2d)$. For $q<q_0$ the bound is nonpositive. On $[q_0,r]$ the function $\Phi$ is convex and $\Phi(r)=S$.
We have $\Phi(q_0)\le0$. This is immediate for $r\ge2d$. For $r<2d$, minimality gives $k\le5$ and $d\ge2$. Use
$$
 \Phi(0)\le\left(\tfrac54(2-\sqrt2)^2-1\right)d^2+1<0.
$$
The chord bound therefore yields
$$
 \Phi(q)\le S\frac{q-q_0}{r-q_0}\le S\frac qr
 \qquad(q_0\le q\le r).
$$
Since $q\ge1$, each summand of (1) is at most $S q/r$. Summation proves (1).

## Three frames

Here $r^2\le2d^2+1$ and $1\le p\le d/2$, the latter by $d\ge2$ and $2d^2+1\le 9d^2/4$. For $q=q_j\le p$ we have $D_j\le0$. For $a=q-p>0$ put $u=b_j-a$, so $0\le u\le2p$. Expansion gives
$$
 D_j-q^2+1=a^2-p^2+1-a(2p-u)-u^2/4\le a^2-p^2 .
$$
Indeed $a(2p-u)+u^2/4\ge2p-u+u^2/4\ge2p-1\ge1$.

If at least two indices have positive $a$, their positive $a$ values sum to at most $r-2p=d-p$. The left side of (1) is at most $(d-p)^2-2p^2=S-1$. If there is none, the claim follows from $S\ge0$.

Suppose just one index has $a>0$. If $a\le d/3$, maximize $\tfrac34(b+a)^2-b^2$ at $b=3a$ to obtain
$$
 D_j-q^2+1\le2a(a-p)-p^2+1\le d(d-2p)-p^2+1=S .
$$
The second inequality is immediate for $a\le p$. Otherwise $2a\le d$ and $a+p\le2d/3$, so $a-p\le d-2p$.

For $a>d/3$ the same quadratic is maximized on $[0,d]$ at $b=d$. Writing $t=r-q$ gives
$$
 D_j-q^2+1\le \tfrac34(2d-t)^2-d^2-q^2+1
 = S-(3d-2r)t-t^2/4\le S .
$$
All remaining summands are nonpositive. This proves (1) in every case. $\square$

In particular the least number of frames for $r\ge d$ and $r>1$ is exactly
$$
 \max\{3,\ 1+\lceil(r^2-1)/d^2\rceil\}.
$$
For two frames the dimension count leaves only $r=d$, where a rank-one invariant line projection for the relative unitary gives a nonscalar matrix with equal compressions.
