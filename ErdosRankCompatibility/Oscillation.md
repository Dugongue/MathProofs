# One dominant row per scale in the fourth moment

Let $k_i=2^i$, $a_i=2^{-k_i}$ for $i\ge 1$, $Y_i=x+a_i t$, and take $f\in L^4(\mathbb R)$, real valued. For any interval $I$, write $D_I g$ for the difference of the averages of $g$ on its two halves. Define
$$
 c_{i,d}(x,t)=\sup_{I\ni t,\ 2^{-d}\le |I|\le 2^{1-d}}
       |D_I[f(x+a_i\,\cdot)]|,\qquad d\in\mathbb Z.
$$
Thus the grid, as well as the row, may be chosen after observing the parameters. These suprema are measurable by continuity in the endpoints and approximation by a countable dense set of endpoint offsets from $t$.

**Theorem.** For the integral over $\mathbb R\times[-1,1]$,
$$
 \int \sum_{i<j}\sum_{|d-e|\le k_i/4}
 c_{i,d}^2 c_{j,e}^2\,dx\,dt \le C\|f\|_4^4.                  \tag{1}
$$
In particular, simultaneously for all finite initial segments $1\le i\le N$, put
$$
 R_{N,d}=\sum_{i\le N} c_{i,d}^2-\max_{i\le N}c_{i,d}^2 .
$$
Then
$$
 \int \sum_d (\sup_N R_{N,d})^2\,dx\,dt \le 2C\|f\|_4^4.    \tag{2}
$$
Indeed $R_{N,d}$ increases with $N$, and for a finite list of nonnegative numbers with sum $S$ and maximum $m$ we have $(S-m)^2\le S^2-mS\le S^2-\sum u_i^2$. This allows a different exceptional row at each depth. For $f=1_H$ and any $\epsilon>0$, outside parameter area $O(|H|/\epsilon^4)$ at every depth one can discard at most one row so that the remaining vector of oscillations has Euclidean norm at most $\epsilon$. The bound does not control the sum over depths of the squares of these norms.

## A square function for moving intervals

Write $B_n(y)=\sup_{J\ni y,\ 2^{-n}\le |J|\le 2^{1-n}}|D_J f|$. We prove
$$
                \left\|\sum_n B_n^2\right\|_2\le C\|f\|_4^2 . \tag{3}
$$
First restrict to finitely many $n$. Use three nested dyadic grids with shifts by thirds at a common large power of two as in [Summable collisions](DepthSeparation.md). Every $J$ in this definition lies in a cell at depth $n-3$ of one of the grids. Work on that grid. Let $E_l$ denote cell averaging at depth $l$, $\Delta_l=E_{l+1}-E_l$, and $M$ the uncentered interval maximal operator. The constant term $E_{n-3} f$ makes no contribution. For $l\ge n-3$, full cells of depth $l$ inside either half of $J$ make zero contribution to $D_J\Delta_l f$. The boundary cells meet $J$ in a set of length at most $6\cdot 2^{-l}$. By Hölder with $p=3/2$,
$$
 |D_J\Delta_l f|\le C2^{-(l-n)(1-1/p)}(M|\Delta_l f|^p(y))^{1/p}.
$$
Sum using local convergence of the dyadic averages, then use the triangle inequality in $\ell^2$ and the summability of the displayed weights. This bounds $\sum_n B_n^2$ pointwise by a constant times the sum over the three grids of $\sum_l (M|\Delta_l f|^p)^{2/p}$.

For $q>1$ the weighted maximal inequality
$$
 \int (Mg)^q h\le C_q\int |g|^q Mh\qquad (h\ge0)
$$
follows by the same argument as Section 3 of [Summable collisions](DepthSeparation.md). For a dyadic grid integrate the level estimate there against $qs^{q-1}\,ds$, which integrates $s^{q-2}$ up to $2|g|$. The three-grid comparison transfers it to intervals. By truncation it holds for nonnegative locally integrable data. Applying it with $q=2/p$ and dualizing against nonnegative $L^2$ functions $h$, using $\|Mh\|_2\le C\|h\|_2$, gives
$$
 \left\|\sum_l (M|\Delta_l f|^p)^{2/p}\right\|_2
 \le C\left\|\sum_l|\Delta_l f|^2\right\|_2 .
$$
For completeness, on a finite range $b\le l<c$ telescope the differences of $(E_l f)^2$. Then
$$
 \sum_{l=b}^{c-1}|\Delta_l f|^2
  =(E_c f)^2-(E_b f)^2-2\sum_{l=b}^{c-1}(E_l f)\Delta_l f.
$$
The summands in the final sum are orthogonal in $L^2$, so the squared norm of that sum is at most $\int (Mf)^2\sum_l|\Delta_l f|^2$ on the same range. If $U$ is the $L^2$ norm of the left side, then $U\le 2\|f\|_4^2+2\|Mf\|_4 U^{1/2}$. The maximal bound at exponent four gives $U\le C\|f\|_4^2$, uniformly in grid and truncation. This proves (3) by monotone convergence.

## Change of scale

We have $c_{i,d}=B_{d+k_i}(Y_i)$. Apply the nonnegative function version of Section 2 of [Summable collisions](DepthSeparation.md) with $f_n=B_n^2$. Finite lists of integer labels are allowed by translating all labels to positive ones. Its right side is bounded by (3) squared. This proves (1).

In particular one may assign scales by local averages of a single arbitrary measurable deletion set of finite length, without making a disjoint partition of that set into preassigned depths. Single-row losses can still accumulate at separated scales. These estimates alone do not yield an avoiding similarity.

## Arbitrary sparse subsequences

Both conclusions also hold for positive $a_i=2^{-k_i}$ with $k_i$ as in Section 4 of [Summable collisions](DepthSeparation.md), with $k_1\ge8$ in the real case and the tolerance in (1) changed to $k_i/8$. Indeed put $n=d+\lfloor k_i\rfloor$. Then $c_{i,d}\le B_n(Y_i)+B_{n+1}(Y_i)$, and for the two integer labels $n,m$ we have
$$
 |(n-k_i)-(m-k_j)|\le k_i/8+1\le k_i/4
$$
in the real case. For integral exponents the rounding error vanishes. Use the functions $(B_n+B_{n+1})^2$ in the pair estimate, with the same bound up to constants by (3). In particular every positive sequence tending to zero admits a subsequence with this conclusion simultaneously for all $f$, with the exceptional parameter sets allowed to depend on $f$.
