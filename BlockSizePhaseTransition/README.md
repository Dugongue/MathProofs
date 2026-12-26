# An exact block-size threshold in equivariant Gram recovery

With one unknown wrong scalar pair, loss of order $r$ can be necessary even if one allows rank $r+1$ and arbitrarily many negative eigenvalues. It can also be necessary at unlimited rank if positivity is imposed. Allow **both** rank $r+2$ and one negative eigenvalue, and the optimal worst-case loss is exactly one site.

The threshold generalizes to any combination of bad sites and wrong pairs, including a bound on the site dimensions. A single damaged pair can spend two rank dimensions per local coordinate while spending only one negative direction. A transitive example saturates both inequalities at once.

## Theorem

The real symmetric observation has site dimensions at most $b\ge1$. A positive semidefinite ideal of rank at most $r\ge1$ agrees with it except at $p$ or fewer whole sites and on at most $m$ further off-diagonal pairs. At uncorrupted sites diagonal blocks are exact. The graph on the further pairs has maximum degree at most $\Delta$ and degeneracy at most $d$. Set $m=0$ if either graph cap is zero.

Require a single equivariant prediction of rank at most $r+k$ with at most $v$ negative eigenvalues, for nonnegative integer allowances. Loss for each explanation is the minimum number of sites to discard to get principal agreement. Put
$$
 u=p+m,\quad s=\min(r,k+1,v+1),\qquad
 F=\frac{rp}{s}+r\min\left\{\Delta,\frac{rd}{s},\sqrt{\frac ms},\frac ms\right\}.
$$
The optimal worst-case loss over all finite inputs is, up to absolute constant factors,
$$
 \begin{cases}
 \min(u,F) & 2bu\le k\ \text{and}\ bu\le v,\\
 F & \text{otherwise}.
 \end{cases}
$$
The transition inequalities are exact. In particular when $u$ is small compared with $s$ and $s$ is small compared with $r$, crossing the threshold can change the order from $ru/s$ to $u$.

The upper bound respects simultaneous changes of local bases and permutations of sites and uses the deterministic fixed-parameter algorithm of [two allowances in Gram recovery](../RecoveryInertiaFrontier/README.md) or simply the observation itself. The lower bound uses only permutation symmetries and holds for rational entries and identity diagonal blocks.

## 1. Upper bounds and scalar examples

The cited theorem yields $O(F)$ without any size constraint. After at most $u$ deletions the observation itself is a principal restriction of the ideal: take the corrupted sites and one endpoint of each further pair. Restoring at most $bu$ scalar coordinates increases rank by at most $2bu$ and negative inertia by at most $bu$ by interlacing. Thus in the first regime one can also return the observation.

For the lower bound we isolate exactly where the unrestricted theorem needs larger blocks. The following parts of its proof use only scalars.

- For $s\ge r/1024$ its Section 5 gives $\Omega(F)$. This covers all large allowances.
- For $s<r/1024$, the whole-site term $rp/s$ when $p\ge s$ uses $q=s$ affected grids with scalar entries. For $m\ge s$ and positive graph caps, the edge term uses only scalars as well. These are respectively the whole-corruption and ordinary-edge choices of Section 4 there, both with $b=1$. When either budget is at least $s$, its term is at least $r$, so the contribution of any other budget below $s$ is absorbed. Taking the larger of the applicable examples suffices.

Thus assume $s<r/1024$, $p,m<s$ and $u>0$. Here $F=ru/s$. The two budgets always give a lower bound of order $u$. With $p>0$, compare the constant sign Gram matrix with the one reversing half the signs on $2p$ sites. The two explanations of the first observation agree only after at least $p$ sites are dropped between them. For $m>0$, compare $m$ orthogonal unit directions repeated in pairs with the same directions having the second vector in each pair negated. This uses rank $m\le r$ and just a matching of $m$ changes. Again the union of the two exceptional sets must meet every pair. This proves the first regime and leaves only the threshold failure.

## 2. A transitive observation using one edit

For $n\ge4$, let $J$ be the all-ones matrix and observe
$$ A=I-J/(n-1). $$
This matrix has rank $n$, exactly one negative eigenvalue, and inverse $I-J$ with vanishing diagonal. Change the single unordered pair $12$ by adding one in both positions to get $L$. Then $L$ is positive semidefinite of rank $n-2$.

Indeed $B=I+e_1e_2^{\mathsf T}+e_2e_1^{\mathsf T}$ has quadratic form
$$ (x_1+x_2)^2+\sum_{i=3}^n x_i^2. $$
Subtracting $(\sum_i x_i)^2/(n-1)$ centers these $n-1$ independent linear measurements and leaves rank $n-2$. Divide $A,L$ by $(n-2)/(n-1)$ for identical unit diagonals. The corrected first two vectors coincide, and together with the others they represent a regular simplex with one repeated vertex.

## 3. Combining both budgets

Suppose $2bu>k$ or $bu>v$. Write
$$
 h=\min(\lfloor k/2\rfloor+1,v+1),\qquad q=\min(u,h),\qquad a=\lceil h/q\rceil.
$$
Then $s/2\le h\le s$, $bu\ge h$, $a\le b$ and $h\le aq\le2h$. Use $q$ identical copies of Section 2 with
$$ n=\lfloor r/(aq)\rfloor+2. $$
Tensor each matrix by $I_a$, keeping each site as one label. Set cross blocks between copies to zero. All $q$ pairs can be explained: charge up to $p$ by declaring one endpoint of each corrupted and use the remaining at most $m$ as ordinary matching errors. The ideal rank is $aq(n-2)\le r$.

Pad both matrices by $r-aq(n-2)$ disjoint scalar all-ones squares of order $qn$, with zero cross terms. The observed rank is $r+2aq$ and its negative inertia is $aq$. By the definition of $h$ at least one allowance is violated.

The $qn$ original labels form a single orbit of the observation, and each padding class can be permuted internally. Suppose the prediction agrees with the ideal off fewer than $qn/4$ labels. Drop one endpoint of each changed pair as well. Since $n>4$, the prediction now agrees with the observation on more than half of every indicated orbit. A uniform symmetry sends any two endpoints simultaneously into the retained set with positive probability. Equivariance forces equality everywhere, contradicting the allowances.

The loss is at least $qn/4=\Omega(r/a)$. Since $u<2s$, $q=\min(u,h)\ge u/4$, so $a\le 8s/u$. This proves $\Omega(ru/s)$ in the remaining case. The zero-budget case is immediate. $\square$

For the opening example take $b=m=1$, $p=0$ and positive graph caps. Above threshold the direct upper bound is one and the pair comparison in Section 1 forces one. Below threshold Section 2 alone gives the large-rank obstruction at $n=r+2$.
