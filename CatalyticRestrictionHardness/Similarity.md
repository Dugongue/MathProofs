# Exact copies under slow conditional deletions on geometric blocks

Consider the pattern $A=\{2^{-2^i}:i\ge0\}$. For each $n\ge1$ let $D_n$ consist of half-open binary intervals at depth $e_n=2^{n+1}$ in $[0,1)$. In every binary interval at depth $d_n$, require that $D_n$ occupy at most a fraction $p_n$. Thus the list of forbidden continuations may depend arbitrarily on the entire preceding word. Put $E=[0,1)\setminus\bigcup_n D_n$ and suppose it has positive measure.

**Theorem.** Either of the following conditions suffices.

* Full consecutive blocks, $d_n=2^n$, with
$$
 \sum_n p_n\exp\left(100\sum_{m\le n} m p_m\right)<\infty,\qquad n p_n\to0.
$$
In particular $p_n=o(n^{-2})$ suffices.
* Shortened blocks, $d_n=3\cdot 2^{n-1}$, with $\sum_n p_n<\infty$ and $n p_n\to0$.

For almost every $x\in E$ there are arbitrarily large integers $K$ for which
$$
 \{u\in[0,1]:x+2^{-K}(1+u)A\subseteq E\}
$$
has Hausdorff dimension one. In particular the simultaneous parameter set of exact copies has dimension two, by the slicing theorem. In the second case the dimension conclusion on fibres holds for all sufficiently large $K=2^J$ for almost every base.

The [conditional tree bound](../ErdosInfiniteCompatibility/ConditionalTrees.md) uses a global estimate on overlaps. In these geometries it asks for $\sum_n p_n\exp(cn)<\infty$ for some $c>0$. Here we count overlaps in the actual range of prefix lengths. For instance $p_n$ of order $1/(n^2\log(n+1))$ is allowed in both cases, although even $\sum n p_n$ diverges. The full conjecture for general hosts remains outside this result.

## Proof

Choose $K=2^J$ with $J$ large. Work on the binary sequence space of $u$ with its fair measure, mapping cylinders to closed intervals. A test at level $n$ and row $i$ moves $x$ to $x+2^{-w}(1+u)$ for $w=K+2^i$. If $w\ge e_n$ all such rows together move by at most $2^{1-e_n}$. Exclude base points within this distance of $D_n$, at length cost at most $5p_n$. This includes all tests $n<J$. The combined cost within $E$ tends to zero as $J$ increases. Indeed for each fixed test the true displacement is at most $2^{-K}$, the boundary is finite, and the displayed summable bound applies. Also exclude $x$ within $2^{-K}$ of the right endpoint of the unit interval.

For $w< e_n$ put $s=d_n-w$ and $t=e_n-w$. Forbid each cylinder of length $t$ whose closed image meets $D_n$. If $s\ge0$ the conditional probability after any $s$ bits is at most $9p_n$. Indeed the image of that prefix touches at most three depth-$d_n$ intervals, each containing at most $p_n 2^{e_n-d_n}$ forbidden intervals. Each forbidden interval touches at most three images of length-$t$ cylinders within the prefix. The bound also holds at the ends after extending deletions by the empty set outside the unit interval.

Call these events regular. For $n\ge J+2$, every row $i<n$ is regular, and its prefix window $[s,t]$ lies in
$$
              [2^{n-2},2^{n+1}].
$$
At $n=J,J+1$ regular windows are contained in $[0,2^{J+2}]$. Rows $i>n$ are already handled by small displacement. The row $i=n$ is regular in shortened blocks whenever $n\ge J+2$, with the same window bound. In shortened blocks at $n=J$ only $i<J$ needs attention and $s\ge0$, and at $n=J+1$ even $i=n$ has $s=0$. Thus no irregular events occur there.

## Counting regular events

Assign weight $18p_n$ to each regular event and denote the total weight ending at length $l$ by $v_l$. Write $Q_j=\prod_{l=1}^j(1-v_l)$, $Q_0=1$. There are at most $n+1$ regular events in a test. Every window meets windows from only a bounded number of neighboring test indices, uniformly in $J$, by the displayed dyadic bounds. Consequently for large $J$ the total weight of events whose windows meet any given regular window is at most $1/4$, since $n p_n\to0$. In particular $v_l\le1/4$ and
$$
 Q_s/Q_t\le e^{1/2}<2
$$
for every such window. Thus
$$
 \sum_{\mathrm{regular}:\ t=l}9p_n Q_s/Q_{l-1}\le v_l,\qquad
 \sum_{\mathrm{regular}:\ s<l<t}9p_n Q_s/Q_t\le 1/2.
$$

Every cover by cylinders of paths surviving all regular tests must have total cost at least $1/2$, charging $2^{-j}/Q_j$ per cylinder of length $j$. To see this, add the cover to the forbidden prefixes. If no path remains, compactness gives a finite obstruction. Let $F_j$ be the fair mass still present through depth $j$ and $c_j$ the sum of fair masses of covering cylinders there. A depth-zero cover already suffices for the bound, so suppose $F_0=1$. Conditioning on the earlier prefix yields
$$
 F_l\ge F_{l-1}-\sum_{t=l}9p_n F_s-c_l.
$$
Set $G_l=F_l/Q_l$, $a_l=(G_{l-1}-G_l)_+$. Subtract the bound using $Q_{l-1}-Q_l=v_l Q_{l-1}$ to obtain
$$
 a_l\le c_l/Q_l+\sum_{t=l}9p_n(Q_s/Q_l)\sum_{s<j<l}a_j.
$$
Summing through the first extinction depth and using the second weight bound proves the cover claim since $\sum a_l\ge1$.

## Crossing rows in full blocks

If $s<0<t$ charge the forbidden cylinders as part of the cover. For each $u$ prefix the measure of bases causing its rejection is at most $3p_n$ by enlarging each forbidden interval by its length. Thus the expected cost integrated over $x\in E$ is at most $3p_n/Q_t$ for this event.

At $n=J,J+1$ at most $n+1$ events per test occur, and for $t\le2^{J+2}$ the inverse weights are bounded by two for sufficiently large $J$ by the same finite overlap estimate. Their total integrated cost tends to zero. At $n\ge J+2$ only $i=n$ crosses, with $t\le2^n$. Only tests through $n+2$ contribute to $Q_t$. Hence
$$
 Q_t^{-1}\le\exp\left(36\sum_{m=J}^{n+2}(m+1)p_m\right)
 \le 2\exp\left(100\sum_{m\le n}m p_m\right)
$$
for sufficiently large $J$. The full-block hypothesis makes the integrated cost tend to zero. In particular $p_n=o(n^{-2})$ works because the inner sum is $o(\log n)$.

Except for a set of bases of vanishing measure, crossing costs total at most $1/4$. For every remaining base every cylinder cover of the final surviving paths therefore costs at least $1/4$. Since $v_l\to0$, $Q_l^{-1}=\exp(o(l))$. Every interval of length at most $2^{-l}$ meets at most three level-$l$ cylinder images, so the lower bound implies Hausdorff dimension one. A subsequence with summable exceptional measures proves the almost-everywhere assertion. For shortened blocks only the small displacement exclusions remain, and these decrease with $J$ if for each test one uses the radius $\min(2^{-K},2^{1-e_n})$. Their intersection is null inside $E$ by the earlier estimate. This proves the stronger eventual statement.
