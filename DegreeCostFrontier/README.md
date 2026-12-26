# Sharp equivariant recovery with simultaneous degree costs

**Theorem.** Observe symmetric bilinear blocks on a finite collection of sites. An explanation consists of an ideal of rank at most $r\ge1$ and at most $p$ wholly corrupted sites. Ignore diagonal errors. On the remaining sites the graph $G$ of wrong off-diagonal blocks is $d$-degenerate, has maximum degree at most $\Delta$, and satisfies any given finite list of bounds
$$ \sum_v \Phi_j(\deg_G v)\le M_j . $$
Each cost is nonnegative, vanishes at zero, and $\Phi_j(x)/x$ is nondecreasing on positive integers. The list can be empty. Write
$$
 s=\min(r,k+1),\qquad
 T=\max\{x\in\mathbb Z_{\ge0}: x\le\Delta,\quad sx\le rd,\quad
 sx\,\Phi_j(x)\le M_j\text{ for every }j\}.
$$
At output rank at most $r+k$, the optimal worst-case principal loss for equivariant recovery is
$$
 \boxed{\displaystyle \Theta\left(r+\frac{rp}{s}+rT\right)} .
$$
The constants are independent of the list, costs, field and all budgets. This includes the case of a single field fixed in advance, in every characteristic. Loss counts the sites missing from a square of agreement with the ideal. One prediction works for every explanation. The upper bound respects site permutations and independent local basis changes on arbitrarily large blocks, and the lower bound allows even unrestricted editing on scalar sites.

The upper algorithm is deterministic in $f(r,p,T)N^{O(1)}$ field operations, equality tests and discrete bit operations, assuming exact polynomial-time cost comparisons on the explicit input, or with those comparisons counted separately. The cost bounds and degree caps concern the actual error graph after the corruptions are removed. One can set the degeneracy bound equal to the degree bound if only the latter is known, or make the degree bound redundant by setting it at least $rd$ when only degeneracy is given.

**Examples.** With at most $m$ erroneous unordered pairs in addition to both graph caps, the formula becomes
$$
 \Theta\left(r+\frac{rp}{s}
 +r\min\left\{\Delta,\frac{rd}{s},\sqrt{m/s}\right\}\right).
$$
Indeed use $\Phi(x)=x$ and budget $2m$. With only an edge count one can take both graph caps equal to $m$, obtaining order $r+rp/s+r\sqrt{m/s}$. A moment $\sum_v\deg(v)^q\le M$ with $q\ge1$ supplies the cutoff $(M/s)^{1/(q+1)}$. Several moments, including arbitrarily high ones, can be imposed together. Integer rounding is absorbed by the first term.

## 1. Upper bound

Compute $T$ by monotone search. At least one inequality fails at $T+1$.

- If $T=\Delta$, apply [bounded-degree recovery](../SharpDegreeRecovery/README.md) at degree $T$. Its loss is $O(r(T+1)+p+rp/(k+1))$.
- If $s(T+1)>rd$, apply [arbitrary-field recovery for degenerate errors](../AllFieldSharpRecovery/README.md). Here $d<T+1$, and $rd+r^2d/(k+1)\le2r^2d/s<2r(T+1)$.
- Otherwise some cost has $s(T+1)\Phi_j(T+1)>M_j$. There are fewer than $s(T+1)$ sites of degree greater than $T$ by monotonicity. Treat these as additional whole-site corruptions in the promise and apply bounded-degree recovery with parameters $p+s(T+1)$ and $T$. The algorithm does not need their identities. The extra loss is $O(r(T+1))$.

Since $p+rp/(k+1)$ is within a factor two of $rp/s$, this gives the assertion including parameter dependence.

## 2. The easy lower regimes

The [diagonal lower bound](../DiagonalRankFrontier/README.md) with no ordinary off-diagonal errors supplies $\Omega(r+rp/s)$. It therefore suffices to prove $\Omega(rT)$ for $T\ge2048$.

If $s\ge r/128$, we have $d\ge T/128$. Compare the zero ideal and $r$ disjoint all-ones squares of order $l=\lfloor T/256\rfloor$ under the zero observation. Their error graphs meet both caps. For each cost the total is at most $rl\Phi_j(T)\le sT\Phi_j(T)$. The union of the two loss sets must cover $rl$ diagonal differences. This proves the required order in this regime.

## 3. Concentrating the entire error budget on a few copies

Now $s=k+1<r/128$. We modify the [star-grid construction](../DegeneracySymmetryGap/README.md). Two features matter here. Row zero has extra copies so that it cannot be cheaply discarded. Most identical grids have **no error at all**. Equivariance transmits the rank obstruction from the damaged grids to the entire collection.

Choose $l$ within three below
$$ L=\max\{8,\lfloor T/(8d)\rfloor\} $$
such that $l$ and $l^2-l+1$ are nonzero in the field. The four-integer argument of the star-grid theorem applies. Put
$$ a=\min\{d,\lfloor T/(8l)\rfloor\},\qquad x=la. $$
Then $T/32\le x\le T/8$. Indeed $l\ge L-3\ge T/(32d)$ and $l\le T/8$ gives $\lfloor T/(8l)\rfloor\ge T/(16l)$. Also $l\le r/(8s)$ by $sT\le rd$ and the assumed regime.

Use $g=\lfloor r/(2l)\rfloor\ge s$ grids. Each has $l$ columns, $l$ moving rows and one stationary row. Each moving cell contains $a$ sites, each stationary cell $la$ sites. Thus each grid has $lx$ sites of each kind.

For clarity, the observed form in one grid is $B Q^{-1}B^{\mathsf T}$ with columns of $B$ the column indicators followed by the moving row indicators, and
$$ Q=\begin{pmatrix}I&J\\J&J-I\end{pmatrix} $$
where $J$ is all ones of order $l$. This has rank $2l$ by the choice of $l$. In exactly $s$ grids select one moving row of centers. Subtract ones on same-column pairs having at least one center, including center diagonals, to form the ideal. The rank becomes $2l-2$ by the inverse-form identity of the star-grid proof. More explicitly this grid is obtained by repeating each stationary site of the original grid $l$ times with identical rows and columns. Such repetition preserves both ranks since the old matrices are submatrices and the replication matrices are injective. Leave every other grid unchanged. Use zero entries between grids.

In each affected column the $a$ centers form a clique joined to all noncenters, which are independent. Removing noncenters first proves $a$-degeneracy, and the largest degree is less than $2x\le T$. The sum of degrees in a damaged grid is at most $4la x=4x^2$, by charging every edge to a center. Therefore every cost in the list simultaneously satisfies
$$
 \sum_v\Phi_j(\deg v)
 \le 4s x^2\frac{\Phi_j(T)}{T}
 \le sT\Phi_j(T)\le M_j .
$$
This is why the cost per unit degree is assumed nondecreasing.

## 4. Transitivity and rank

Put $n_*=glx$. Add $r-2lg+2s$ disjoint all-ones padding squares of order $n_*$ to both arrays, again with zero cross blocks. The ideal rank is exactly $r$ and the observed rank is $r+2s>r+k$. The observation admits permutations of the grids, of columns and of moving rows within each grid, and arbitrary permutations inside each cell. Hence the moving sites form one orbit of size $n_*$, the stationary sites another of the same size. Each padding square can be permuted internally.

Suppose an equivariant prediction agrees with the ideal after fewer than $n_*/4$ deletions. Exclude also the centers, numbering $sx\le n_*/l\le n_*/5$. The prediction agrees with the observation on a square containing strictly more than half of every orbit of the indicated subgroup. For any ordered pair, a uniform subgroup element sends each endpoint marginally uniformly into its orbit. Some element sends both into that square by the union bound. Invariance forces equality on the whole array, contradicting the rank allowance.

Finally $gl\ge r/4$ and $x\ge T/32$ imply $n_*=\Omega(rT)$. This proves the lower bound and completes the tradeoff. $\square$
