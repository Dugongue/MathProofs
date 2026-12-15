# Polynomial completion of prescribed spherical curvature moments

Use the unit round sphere with normalized area, $\Delta=\operatorname{div}\nabla$, and harmonic projection $\Pi_N$ through degree $N$. For $w>0$ the metric $w^{-2}g_0$ has relative area density $p=w^{-2}$ and Gaussian curvature
$$
 H(w)=w^2+w\Delta w-|\nabla w|^2.
$$

**Theorem.** Fix a smooth real $K$ and any $c>0$ with $c^2>\max K$. There is a constant $A$ depending only on these data such that for every integer $N\ge1$ a positive spherical polynomial $w$ exists with
$$
 \Pi_N H(w)=\Pi_N K,\quad
 \max(\deg w,\deg H(w))\le AN,\quad
 \|w-c\|_\infty\le A/N,\quad \|H(w)\|_\infty\le AN .
$$

In particular each finite harmonic prescription admits a completion in a finite-dimensional quadratic curvature model with a positivity requirement. The prescription may come from a function impossible to realize globally, such as $K=-1$. The companion notes [on the Sobolev threshold](Threshold.md) and [on concentration](Jackson.md) give sharpness results for the order of growth.

It suffices to prove existence for large $N$, since a completion at a larger index covers all smaller indices after enlarging $A$.

## 1. Two frequency estimates

For fixed smooth real $F$, smooth $a$ and $j\to\infty$, write $U_j=a e^{ijF}$. The following estimates each hold for every $r>0$.

* If $|\nabla F|\ge\eta>0$ on the support of $a$ and $\sqrt{L(L+1)}\le j\eta/2$, then $\|\Pi_L U_j\|_2=O_r(j^{-r})$.
* If $L=\lceil Bj\rceil$ with $B>2(1+\|\nabla F\|_\infty)$, then $\|(I-\Pi_L)U_j\|_{C^2}=O_r(j^{-r})$.

Pair against an $L^2$-unit real harmonic $Y$ of degree $l$ with $\lambda=l(l+1)$. For a smooth amplitude $b$,
$$
 (\Delta+\lambda)(e^{ijF}b)=e^{ijF}
 \left((\lambda-j^2|\nabla F|^2)b+ij(2\nabla F\cdot\nabla b+b\Delta F)+\Delta b\right).
$$
The pairing of the left side with $Y$ vanishes. Set $b=a/(\lambda-j^2|\nabla F|^2)$ near the support and extend by zero where necessary. In the first case for $l\le L$, or the second for $l>L$, the reciprocal and each fixed derivative are $O((j+l)^{-2})$ on a neighborhood of the support by the strict gaps. Thus the pairing with amplitude $a$ equals a pairing with a new amplitude supported there, bounded in each fixed smooth norm by $O((j+l)^{-1})$ using two more derivatives of $a$. Iteration gives $O_s((j+l)^{-s})$ for every integer $s$. Sum squares over $2l+1$ basis elements per degree. In the second case include the weight $(1+\lambda)^4$ and use $H^4\subset C^2$ on the sphere. Taking $s$ large proves both estimates.

## 2. Producing the required low degrees

Put $D=c^2-K>0$. Choose finitely many smooth functions $\chi_i$ with $\sum_i\chi_i^2=1$, each supported where a smooth real phase $F_i$ has nonvanishing gradient. Use coordinate patches, cutoffs normalized by the square root of their squared sum, and coordinate functions extended smoothly from neighborhoods of the supports. Multiply successive phases by sufficiently large positive constants so that on each overlap the later gradient has magnitude more than twice the earlier one. Thus all the phases
$$
 F_i,\quad 2F_i,\quad F_i+F_k,\quad F_i-F_k\quad(i\ne k)
$$
have gradients bounded below in magnitude by a common $\eta>0$ on the respective supports or intersections.

Set $b_i=\sqrt D\,\chi_i/|\nabla F_i|$ on the relevant neighborhood, extended by zero. In the real space of degrees at most $N$ let $\|h\|_2\le N^{-2}$ and put
$$
 B_i=b_i(1+h/(2D)),\qquad
 v_h=c+j^{-1}\sum_i B_i\cos(jF_i),\qquad j=JN ,
$$
with $J$ a large fixed integer. The addition identity for harmonics, summed over degrees through $N$, gives
$$
 \|h\|_\infty=O(N^{-1}),\quad \|\nabla h\|_\infty=O(1),\quad
 \|\Delta h\|_\infty=O(N),\quad \|\Delta h\|_2=O(1).
$$
Indeed for an orthonormal basis of degree $l$ the sum of squared values is $2l+1$ and that of squared gradient norms is $l(l+1)(2l+1)$ by rotation invariance and integration. Apply Cauchy–Schwarz and the Laplace eigenvalue formula.

Expand $H(v_h)$ by the product rule and the trigonometric product identities. The part without an oscillating factor is exactly
$$
 \begin{aligned}
 c^2-\sum_i B_i^2|\nabla F_i|^2
   +\frac1{2j^2}\sum_i (B_i^2+B_i\Delta B_i-|\nabla B_i|^2)
 &=K-h-\frac{h^2}{4D}+R_h,\\
 \|R_h\|_2&\le C_0 j^{-2}.
 \end{aligned}
$$
In fact $v_h\Delta v_h$ and $-|\nabla v_h|^2$ each contribute half of the negative phase energy. The displayed bounds on $h$ give the remainder estimate with $C_0$ independent of $J,N,h$.

Every other term projects to $O_r(j^{-r})$ in $L^2$ through degree $N$ for every $r$, once $J$ is sufficiently large and fixed. To see uniformity in $h$, pair with any unit vector $g$ of degrees at most $N$. Expand derivatives by the product rule. Each pairing is a sum of integrals of a fixed smooth amplitude times an oscillating factor from the list above, multiplied by a spherical polynomial of degree at most $3N+2$ and norm bounded by a fixed power of $j$. Indeed, besides $g$ there are at most two factors drawn from $h,\Delta h$ and ambient components of $\nabla h$. The latter have degree at most $N+1$ by the tangential projection formula. The first frequency estimate through $3N+2$ now proves the assertion.

## 3. Keeping the answer polynomial

In $v_h$, before multiplying by $h$, replace each of
$$
 b_i\cos(jF_i),\qquad (b_i/(2D))\cos(jF_i)
$$
by its projection through degree $\lceil Bj\rceil$ for one fixed sufficiently large $B$. Call the result $w_h$. The second frequency estimate gives $\|w_h-v_h\|_{C^2}=O_r(j^{-r})$ for every $r$, uniformly in the ball, since $\|h\|_{C^2}$ grows at most polynomially by the same Sobolev bound. Hence the curvature changes by a uniformly negligible amount in the supremum norm. Both $v_h$ and $w_h$ are within $O(j^{-1})$ of $c$, their gradients are bounded, and their Laplacians are $O(j)$ in supremum norm by direct differentiation. Thus $w_h$ is positive for large $N$ and its curvature has the desired size. Both $w_h$ and $H(w_h)$ are spherical polynomials of degree $O(N)$ by the tangential projection formula.

The continuous map
$$
 h\longmapsto h+\Pi_N(H(w_h)-K)
$$
has norm at most $O(N^{-3})+C_0/(J^2N^2)+O_r(j^{-r})$ in $L^2$ since $\|h^2\|_2\le\|h\|_\infty\|h\|_2$. Choose $J$ to meet the frequency gap and $C_0/J^2<1/2$, then take $N$ sufficiently large. The image of the closed ball of radius $N^{-2}$ lies in the ball of radius $3N^{-2}/4$. Brouwer's theorem provides the required fixed point.

The curvature realizing the finite data varies with $N$. The matching condition is a finite family of quadratic equations in the coefficients of $w_h$. Positivity on the sphere is a real polynomial condition with a universal quantifier over the three coordinates of a unit vector. Thus each bounded-degree problem is semialgebraic by real quantifier elimination. The estimates control how the degree and the outlying curvature can grow together.
