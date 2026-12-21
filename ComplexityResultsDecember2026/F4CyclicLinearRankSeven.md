# Exact linear constacyclic multiplication rank over F4 at every length

**Status:** Informal, directly checkable proof, for review. No novelty claim. The seven-product base certificate has a linear first factor; the all-length theorem below covers every nonzero constacyclic twist over F4.

Let $F=\mathbb F_4=\mathbb F_2[\omega]/(\omega^2+\omega+1)$, and let $A=F[x]/(x^6-1)$. We encode field elements by $0,1,2=\omega,3=\omega+1$, so addition is bitwise XOR and $2^2=3$, $2\cdot3=1$, $3^2=2$. Consider
\[
T:F^2\times A\to A,\qquad ((a,b),c)\mapsto(a+bx)c.
\]

**Theorem.** The tensor rank of $T$ over $F$ is exactly **7**. This closes the one-product interval $7\le\operatorname{rank}(T)\le8$ left by the general row-direction bound and full-product interpolation.

## Seven-term upper certificate

Write $c=\sum_{j=0}^5c_jx^j$. In the following table, a row $(u,v,w)$ denotes the rank-one bilinear term
\[
(u_0a+u_1b)\left(\sum_{j=0}^5v_jc_j\right)
\left(\sum_{k=0}^5w_kx^k\right).
\]
All coordinates are field elements encoded as above.

| $t$ | $u=(u_0,u_1)$ | $v=(v_0,\ldots,v_5)$ | $w=(w_0,\ldots,w_5)$ |
|---:|:---:|:---:|:---:|
| 0 | $(1,1)$ | $(0,0,0,1,1,1)$ | $(1,2,3,1,1,1)$ |
| 1 | $(1,2)$ | $(0,0,0,1,2,3)$ | $(1,2,3,1,3,2)$ |
| 2 | $(1,3)$ | $(0,0,0,1,3,2)$ | $(1,2,3,1,2,3)$ |
| 3 | $(0,1)$ | $(0,0,1,0,0,1)$ | $(0,2,3,1,0,0)$ |
| 4 | $(1,0)$ | $(1,0,0,1,0,0)$ | $(1,2,3,0,0,0)$ |
| 5 | $(1,1)$ | $(1,1,1,0,0,0)$ | $(0,3,2,0,0,0)$ |
| 6 | $(1,2)$ | $(1,2,3,0,0,0)$ | $(0,1,1,0,0,0)$ |

The sum of these seven terms equals $T$. A direct coefficient check is the following finite identity, for every $i\in\{0,1\}$ and $j,k\in\{0,\ldots,5\}$:
\[
\sum_{t=0}^{6}u_{t,i}v_{t,j}w_{t,k}
=\begin{cases}1,&i=0,\ k=j,\\1,&i=1,\ k\equiv j+1\pmod6,\\0,&\text{otherwise.}\end{cases}
\]
All 72 field identities were independently expanded and checked from the displayed table. They are also a short reproducible certificate: checking the $2\cdot6\cdot6$ entries requires only the four-element field table above.

## Lower bound

Flatten $T$ along its six output coefficients. The resulting six-dimensional space $H\subset F^2\otimes A^*$ consists of $(\lambda,\lambda\circ M_x)$, where $M_x$ multiplies by $x$. The three nonzero elements of $F$ are exactly the roots of $x^6-1$, and each provides one rank-one line in $H$ through evaluation at that root. There are no other rank-one lines: an eigenfunctional of $M_x^*$ at $\alpha$ must have $\lambda(x^j)=\alpha^j\lambda(1)$, while the infinity row direction has zero intersection with $H$.

Suppose rank-one matrices span a space $S\supset H$ of dimension $h$. The five projective row-direction spaces $P_\ell$ span its rank-one generators, and each $S\cap P_\ell$ has dimension at most $h-6+\dim(H\cap P_\ell)$. Summing the five inequalities gives $h\le5(h-6)+3$, so $h\ge7$. Every tensor decomposition uses at least $h$ rank-one terms. Combined with the seven-term table, this proves exact rank 7.

**Scope.** This result concerns the first-factor-linear cyclic tensor over $F_4$ at $n=6$. It gives no rank bound for full $6\times6\times6$ cyclic convolution. The proof has not been formalized in Lean.

## All cyclic lengths over F4

**Theorem.** For every integer $n\ge1$, the rank over $F_4$ of the restricted cyclic multiplication tensor
\[
((a,b),c)\longmapsto(a+bx)c\pmod{x^n-1},\qquad \deg c<n,
\]
is exactly
\[
 n+\left\lceil\frac{n-\gcd(n,3)}4\right\rceil.
\]
This statement is specific to a linear first factor.

**Proof.** The rational roots of $x^n-1$ in $F_4$ number $z=\gcd(n,3)$. In the output flattening $H$ of dimension $n$, precisely those $z$ roots give rank-one lines. The same five-row-direction argument as above gives the lower bound $n+\lceil(n-z)/4\rceil$. For an upper bound, split a degree-$<n$ second input into blocks of four coefficients. Each block's product with $a+bx$ has degree at most four, so its five coefficients are recovered from four evaluations at $F_4$ and the leading coefficient, using five scalar products. A shorter final block uses at most its length plus one products. This gives $n+\lceil n/4\rceil$ products before reduction modulo $x^n-1$.

If $n$ is odd, $x^n-1$ is squarefree. The Chinese remainder decomposition separates its $z$ linear factors, each of rank one, from a root-free factor of dimension $n-z$. For a root-free factor of dimension $d$, the row-direction lower bound is $d+\lceil d/4\rceil$, and the block interpolation construction gives the matching upper bound. Hence rank is $z+(n-z)+\lceil(n-z)/4\rceil$. If $4\mid n$, or if $n\equiv2\pmod4$ and $3\nmid n$, the displayed lower and upper bounds already agree.

It remains to treat $n=6+12m$ with $m\ge0$. The case $m=0$ is the seven-product theorem above. For $m\ge1$, factor
\[
 x^n-1=(x^6-1)Q_m(x),\qquad Q_m(x)=\sum_{j=0}^{2m}x^{6j}.
\]
For every nonzero $\alpha\in F_4$, $\alpha^6=1$ and $Q_m(\alpha)=2m+1=1$ in characteristic two; also $Q_m(0)=1$. Thus $Q_m$ has no $F_4$ roots and is coprime to $x^6-1$. The Chinese remainder theorem gives a direct sum of the length-six algebra and the root-free algebra of dimension $12m$. The first summand needs seven products by the table above. The second needs at most $12m+\lceil12m/4\rceil=15m$ by block interpolation. Consequently the rank is at most $7+15m$. The general lower bound is $n+\lceil(n-3)/4\rceil=7+15m$. Equality follows.

The five-direction bound and the seven-term table fully establish the formula. It has not been Lean audited, and no claim of originality is made.

**Constacyclic corollary.** The same exact formula holds for $F_4[x]/(x^n-\gamma)$ with every $\gamma\in F_4^\times$, after replacing $\gcd(n,3)$ by the number $z$ of $F_4$ roots of $x^n-\gamma$: namely $\operatorname{rank}=n+\lceil(n-z)/4\rceil$. Here $z=d$ if $\gamma^{3/d}=1$, and $z=0$ otherwise, where $d=\gcd(n,3)$. The proof above covers all $z>0$ cases except possibly $n\equiv6\pmod{12}$; in that case $d=3$, so $z>0$ forces $\gamma=1$, already handled by the factorization. When $z=0$, the general lower and block-interpolation upper bounds agree directly.
