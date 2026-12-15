# Using an interior row of the intersection

The first-row Jacobi–Trudi correction can sometimes be removed by exposing a single **interior** row on one side. The other skew diagram may still touch the row below.

## 1. The test

Write $\lambda=(n-k,\alpha)$ and let $\mu,\nu$ be the other two partitions of $n>0$. Use zero padding and put $\omega_j=\min(\mu_j,\nu_j)$ and $\delta=|\omega|-\lambda_1$. Assume $\delta\ge0$. Choose any $i$ with $\omega_i>0$, and write $r=\omega_i-\delta$. Require

$$
\begin{aligned}
 \omega_{i-1}-\delta+\mathbf1_{\mu_i=\omega_i}&\ge\mu_i &&(i>1),\\
 r&\ge\mu_{i+1},\\
 r&\ge\min\{\nu_{i+1},\ \omega_{i+1}+\mu_i-r-1\}.
\end{aligned} \tag{1}
$$

For $\tau\subseteq\omega$ of size $\lambda_1$ put $a=\mu_i-\tau_i$ and let $D$ be $\mu/\tau$ with row $i$ deleted from both lists. Choose $\rho$ with

$$
 \tau\subseteq\rho\subseteq\nu,\qquad |\rho|=|\tau|+a,\qquad \rho_i=\tau_i .
$$

With $*$ the internal product and ordinary multiplication for induction, the answer is

$$
 g_{\lambda,\mu,\nu}=
 \sum_{\tau,\rho}
 \left\langle s_\alpha,\ s_{\rho/\tau}\big(s_D*s_{\nu/\rho}\big)\right\rangle. \tag{2}
$$

Only ordinary Kronecker problems of size $k-a$ can remain after skew expansion. Fix an eligible row deterministically. Different rows give alternative formulas.

## 2. Proof

Use the Frobenius characteristic, skew restriction and Jacobi–Trudi as in Macdonald, *Symmetric Functions and Hall Polynomials*, Chapter I. For $0\le l\le k$ write

$$
 W_l=\sum_{\tau\subseteq\omega,\ |\tau|=n-l}s_{\mu/\tau}*s_{\nu/\tau}.
$$

These are the $S_{n-l}$-invariants in the restricted tensor product by self-duality. Expanding $s_\lambda=\sum_j(-1)^j h_{n-k+j}s_{\alpha/(1^j)}$ along the first row and using reciprocity gives
$g_{\lambda,\mu,\nu}=\langle s_\alpha,\sum_{j=0}^k(-1)^j e_j W_{k-j}\rangle$.
This also gives zero for negative $\delta$.

For every contributing $\tau$, $|\omega|-|\tau|\le\delta$ implies $\tau_i\ge r$. If $a>0$ then $\tau_{i-1}\ge\mu_i$ for $i>1$. Indeed when $\omega_i=\mu_i$ at least one unit of deficit is spent at $i$, giving the extra one in (1). Also $\tau_i\ge\mu_{i+1}$. Thus $s_{\mu/\tau}=h_a s_D$ by separation, trivially also for $a=0$. Tensor before induction by restricting the other factor to $S_a\times S_{l-a}$. Skew restriction of $\nu/\tau$ gives precisely the terms $s_{\rho/\tau}(s_D*s_{\nu/\rho})$ at level $l$, initially **without** the condition $\rho_i=\tau_i$.

Write $q=\rho_i-\tau_i$. If $q>0$, then $\rho_i\le\tau_i+a=\mu_i$, so this row of $\rho/\tau$ is separate from above. At most $a-1$ added boxes can occur in the next row. Hence
$$
 \rho_{i+1}\le \min(\nu_{i+1},\omega_{i+1}+\mu_i-r-1)\le r\le\tau_i.
$$
This row also splits off, with factor $h_q$. Increase $\tau_i$ to $\rho_i$. The result lies in $\omega$ and is a partition. The other factors are unchanged. This gives a term with empty distinguished row at level $l-q$.

Conversely take such an empty-row term at $l-q$ and decrease $\tau_i$ by $q$. The new value is at least $\omega_i-(|\omega|-n+l)\ge r\ge\mu_{i+1}$, so the decreased list is valid. The size condition on $\rho$ still holds and the separation argument applies. Thus if $V_l$ retains just empty-row terms, $W_l=\sum_{q=0}^l h_q V_{l-q}$. The inverse series with coefficients $(-1)^j e_j$ leaves $V_k$, proving (2).

The last inequality in (1) matters. For $(\lambda,\mu,\nu)=((2,2),(3,1),(2,2))$ and $i=1$ it fails by one. Formula (2) without the hypothesis gives one while the coefficient is zero. Indeed $\tau=(1,1)$ has no admissible $\rho$, and $\tau=(2)$ contributes one via $\rho=(2,1)$. The actual tensor product $[2,2]\otimes[2,2]$ contains just $[4],[2,2],[1^4]$ once each.

## 3. Polynomial witnesses

Suppose every $D$ in (2) has disjoint row columns, meaning that no column contains boxes from two rows. This can be tested in polynomial time on unary inputs. For each adjacent pair in the deleted lists test if the inner upper part can be strictly less than the outer lower part. Feasibility for the relevant $\tau$ is a Boolean dynamic program recording the row index, last chosen part and partial sum, bounded by $n$, with individual upper bounds $\omega_j$ and the extra inequality. Equivalently one may impose that inequality as a cap on the relevant inner part. Intervals in each column ensure that adjacent pairs suffice.

Then $s_D$ is a product of complete functions of the row lengths. For a term of (2), record $\tau,\rho$ and a chain from $\rho$ to $\nu$ with successive size increments the lengths of the rows of $D$ in order. Each successive skew diagram contributes its Schur function. Multiply those functions together with $s_{\rho/\tau}$ and count occurrences of $s_\alpha$ by Littlewood–Richardson tableaux and intermediate partitions in fixed order. This implements restriction of $\nu/\rho$ to the product of row groups followed by induction. Empty data have one encoding. With canonical padding all tests and record lengths are polynomial in $n$, giving a $\#\mathrm P$ rule with zero stipulated when the tests fail.

### A growing example

Take $m\ge2$ and let $P$ have $m$ parts, last part $5m$, consecutive differences $m$ except for the first difference $m-1$. Set
$$
 \mu=(P,4m-1,2m,m),\qquad
 \nu=(P,4m-1,3m),\qquad
 \lambda=(n-2m,\alpha)
$$
for any partition $\alpha$ of $2m$. Here $\delta=m$. The earlier shared-top-row test fails because the first difference is $m-1$. Take $i=m+1$. Now $r=3m-1<\nu_{i+1}$ and the second alternative in the last inequality of (1) holds with equality. The upper condition holds too.

In $D$, the only possible trouble at the top is $\tau_1<P_2$. This consumes the entire deficit, leaving the second skew row empty. The lower two rows are separate because $\tau_{i+1}\ge m$. All other separations follow from the gaps. To see the scale of the count, spend one unit of deficit at each row of $P$, so $a=0$ and $\rho=\tau$. Both skew characters are then permutation characters on words of content $(m,1^m)$ up to reordering. Align every singleton on each side with the repeated letter on the other side. This pair of words has trivial stabilizer, so its orbit contributes the regular representation. The count is at least the number of standard tableaux of $\alpha$. All three Durfee squares can grow, for instance taking $m=2s^2$ and $\alpha=((2s)^{2s})$.

## 4. Checks

Test every ordered triple through size 12 and every eligible row in (1). There were 277,942 comparisons, including 147,541 with $i>1$ and 38,907 with positive deficit and failure of the earlier shared-top-row condition $\omega_1-\delta\ge\max(\mu_2,\nu_2)$. All matched, with 162,531 positive. To reproduce the right side of (2), sum
$$
 \frac{\chi^\alpha(x\cup y)\chi^{\rho/\tau}(x)\chi^D(y)\chi^{\nu/\rho}(y)}{z_xz_y}
$$
over cycle partitions $x,y$ of $a,k-a$ for each term. Use skew rim-hook removal, with $z_x$ the centralizer order, and compare with the ordinary character inner product on $S_n$ evaluated by first-column Jacobi–Trudi.

For an independent audit of the earlier directed-edge rule, use all sizes 1 through 17 with $k\le7$, two equal lengths between one and four for $\mu,\nu$, one orientation of that pair, and the separation conditions of *Kronecker coefficients from tableaux of directed edges*, Theorem 1. Remove horizontal strips for successive letters in reverse order, accumulating net weights. Compare to the same character inner product. All 8,917 tests agreed, with 5,802 nonzero and 3,320 of positive deficit.

The general witness question remains open here. For instance, for squares of side $m\ge3$ the deficit $m^2-m$ exceeds every part, ruling out (1).
