# Adding frequency bands recovers the covering series for locally sparse patterns

For $0<a<1$, the **same** compact host $K$ as in [Short power sums](ShortPowerSums.md) gives
$$
 |B_K(tT)|>0\text{ for some }t\ne0
 \quad\Longleftrightarrow\quad
 \sum_{j\ge1}2^{-aj}N(T,2^{-j})<\infty
$$
for every nonempty bounded pattern $T$ of Assouad dimension less than one. Here $B_K(S)=\{x:x+S\subset K\}$ and $N$ counts covering intervals of the indicated length. Constants and dimension gaps need not be uniform over patterns. In the convergent case the translation measure tends to $|K|$ as $t\to0$. We use the following formulation of local sparsity for some $0\le b<1$ and $C<\infty$,
$$
 N(T\cap I,r)\le C(|I|/r)^b,\qquad 0<r\le |I|
$$
for every interval $I$. Both this property and convergence are unchanged by a fixed nonzero dilation.

Convergence is handled in the companion note. For the converse absorb the dilation into $T$. Suppose $F=B_K(T)$ has positive measure. Work on the unit circle, reducing $F$ modulo one as in that proof. At each sufficiently large $j$, write $r=2^{-j}$ and choose a maximal $r$-separated subset of $T$, of size $m_j\asymp N(T,r)$. Write $\nu_j$ for uniform probability on these points modulo one. Since the diameter of $T$ is at most one, every circle ball of radius $R\in[r,1]$ has $\nu_j$-mass at most $C' (R/r)^b/m_j$. Indeed boundedly many lifts meet $T$, and an interval of length $r$ contains at most two separated points.

Let $f_j$ be the smoothed probability density on holes in the companion proof, with $q_j\asymp2^{(1-a)j}$. The function
$$
 h_j(x)=\int f_j(x+s)\,d\nu_j(s)-1
$$
equals $-1$ on $F$ and has mean zero. For projection $P_l$ onto frequencies $2^l\le |k|<2^{l+1}$, $l\ge0$, we claim
$$
 \|P_l h_j\|_2\le C''(2^{-aj}m_j)^{-1/2}2^{-c|l-j|}
$$
for some $c>0$.

Indeed
$$
 \sum_{|k|<2^{l+1}}|\widehat\nu_j(k)|^2
 \lesssim 2^l m_j^{-1}\max(1,2^{b(j-l)}).
$$
To see this, majorize the cutoff by twice the Fourier coefficients of the Fejér kernel of order $2^{l+2}$, given by $(1-|k|/2^{l+2})_+$. Its kernel is bounded by a constant times $2^l(1+2^l\|x\|)^{-2}$ by the geometric sum formula, with $\|x\|$ distance to the nearest integer. Integrate against two copies of $\nu_j$, summing in doubled radii from $2^{-l}$. For radii below $r$ use the bound at $r$. The series converges since $b<1$.

For $l\le j$ the bound $|\widehat f_j(k)|\lesssim q_j^{-1/2}$ at nonzero frequencies gives the claim with $c=(1-b)/2$. For $l>j$ there is an additional factor $O(2^{j-l})$ in this Fourier bound. Within Andersson's range use integration by parts on the smoothing factor. Outside it integrate twice, using $r|k|\gtrsim\sqrt{q_j}$ there. This proves the claim also above $j$.

Now put $w_j=2^{-aj}m_j$. For any finite set of indices $J$,
$$
 |F|\left(\sum_{j\in J}w_j\right)^2
 \le\left\|\sum_{j\in J}w_j h_j\right\|_2^2
 \lesssim\sum_l\left(\sum_{j\in J}2^{-c|l-j|}\sqrt{w_j}\right)^2
 \lesssim \sum_{j\in J} w_j
$$
by Parseval and weighted Cauchy–Schwarz. Hence the series converges.

## A weaker series without local sparsity

For arbitrary bounded $T$ with positive translation measure the same host forces
$$
 \sum_{j\ge1}\frac{2^{-aj}}j N(T,2^{-j})<\infty.
$$
Use $H_j$ from the companion note. Frequencies $0<|k|<\sqrt{q_j}$ contribute uniformly $O(q_j^{-1/4})$ by Cauchy–Schwarz and Parseval on $1_F$. Those above $2^{4j}$ contribute $O(2^{-j})$ by the same argument and the bound $O(2^j/|k|)$ for the smoothing factor. Hence the middle band has absolute value at least $|F|/2$ on the radius-$r/2$ neighborhood of $T$ for large $j$. Comparing squared norms as in that proof gives
$$
 2^{-aj}N(T,2^{-j})\lesssim_F
 \sum_{\sqrt{q_j}\le |k|\le 2^{4j}}|\widehat{1_F}(k)|^2.
$$
For each fixed nonzero frequency the indices on the right lie between positive constant multiples of $\log(2+|k|)$, apart from finitely many initial levels. Their reciprocal sum is bounded uniformly. Divide by $j$, sum and use Parseval.
