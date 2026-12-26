# Tensor recovery with entire corrupted sites on both sides of a cut

An arbitrary change on one site may affect many rows or columns of a flattening. Applying a matrix theorem with the number of bad sites as the number of bad rows or columns would therefore lose the guarantee. We use overlapping restrictions, a test of agreement by fractional matchings and a final comparison on small rectangles of the original input.

## Theorem

Fix a bipartition into two nonempty sides of $k\ge2$ ordered slots. Each slot is a direct sum of explicitly based spaces at its sites, with separate site sets in different slots. The data are a dense multilinear form $A$ over $\mathbb F_q$. One block means the entire restriction to a tuple of sites. An explanation consists of a form $L$ of rank at most $r\ge1$ across the cut and at most $p$ bad sites. Every block touching a bad site may be changed arbitrarily. Off those sites every set $X$ of sites induces at most $d|X|$ erroneous blocks, where $d$ is a nonnegative integer.

There is a deterministic algorithm in $f(q,k,r,d,p)N^{O(1)}$ time returning a form of rank at most $r$ that agrees with **every** explanation after deleting
$$O(k(p+r(1+kd)))$$
sites, including the bad ones. The deletion set may depend on the explanation. The bound is independent of local dimensions and is optimal in order for each fixed arity when $d\ge1$. No equivariance is claimed for the algorithm's output.

The local input is [dimension-independent block recovery, Theorems 1 and 3](../LocalTensorRecovery/BlockRecovery.md). For any restriction containing no bad sites it returns a form agreeing with $L$ outside at most $z=10^5r(1+kd)$ sites. Indeed the symmetric reduction doubles the rank and uses degeneracy at most $2kd$. In the notation there the bound before conversion back to individual sites is at most $\lceil4(8r'D/3+51r't)\rceil$ with $r'=2r$, $t=8(2kd)+2$, $D=t+4(4kd+1)+1$, which suffices. For restrictions violating the promise, run the same budgeted search and return zero on failure. Its running time is bounded by the same parameters regardless of success.

## A small list of restrictions

Let $n$ be the number of sites. Choose $a=128k(p+1)$ colors. Construct $h=12a\lceil\log_2(n+2)\rceil$ colorings so each pair agrees in at most $2h/a$ colorings. Independent uniform colors have this property with positive probability by the binomial upper tail bound and a union bound. Fix colors one variable at a time without increasing the conditional expected number of violating pairs. Each pair's future collision count is a fixed count plus independent Bernoulli trials of parameter $1/a$, so these comparisons are exact using polynomially many bits.

For each coloring and each set of at most $p$ colors keep the sites outside those colors. Count domains separately even when identical. Write $B=\sum_{j=0}^p\binom aj$. Run the local procedure on every one of these $Bh$ domains $S$, obtaining $T_S$.

Fix one explanation for analysis. The $h$ occurrences obtained by excluding exactly the colors of the bad sites are clean. Call them the reference family. A uniform reference occurrence misses each fixed good site with probability at most $2p/a\le1/(64k)$, hence misses some site of any good tuple with probability at most $1/64$. Each reference answer is correct except at tuples incident with its own set of at most $z$ sites.

## Filtering by overlap

Use fractional matching number, the maximum total nonnegative weight on tuples subject to load at most one on each site. This is a rational linear program. Tuples hit by $j$ sites have fractional matching number at most $j$.

Call two answers compatible if on their intersection the tuples of disagreement have fractional matching number at most $2z$. Reference answers are pairwise compatible. An answer is far if its disagreements with $L$ on good tuples in its domain have fractional matching number above $8z$.

A far answer is compatible with a uniform reference answer with probability at most $1/32$. Indeed take a witnessing fractional matching of mass $m>8z$. Expected loss upon restriction is at most $m/64$. With probability at least $31/32$ at least half the mass survives. At most $z$ of that mass meets exceptional sites of the reference answer. This leaves more than $2z$ mass of actual disagreement.

Try all ordered lists of $\ell=\lceil\log_2(16B)\rceil$ domain occurrences, allowing repetitions. Each list defines a neighborhood of all answers compatible with every listed answer. Some list of reference occurrences has a neighborhood containing the whole reference family and at most $h/16$ far answers. Indeed independent reference choices leave expected far count at most $Bh/32^\ell$. We need not recognize that list. This enumeration fits the claimed time since $(\log(n+2))^\ell\le f(\ell)(n+2)$ by maximizing $x^\ell e^{-x}$.

## Weights and a list of rank-bounded answers

In each neighborhood solve for weights $w_S\in[0,1/h]$ summing to one and slacks $b_i\ge0$ satisfying

$$\sum_i b_i\le p,\qquad \sum_{S: \ i\notin S}w_S\le 1/(64k)+b_i.$$

Skip infeasible neighborhoods. The special neighborhood is feasible using uniform reference weights and unit slack at bad sites. For each tuple accept a block value if it has weight strictly above $1/2$ and use zero otherwise. Absent answers abstain with the denominator still one. Write $V$ for this vote.

In the special neighborhood let a fractional matching of mass $m$ be supported on good tuples where $V$ disagrees with $L$. At each such tuple at least half the weight either abstains or is wrong. Summed against the matching, abstention costs at most $m/64+p$ by the slack constraints. Far answers cost at most $m/16$ by their number and the weight cap. Any other answer incurs error mass at most $8z$ on its own domain. Hence
$$m/2\le m/64+p+m/16+8z,\qquad m\le 4p+32z.$$
The sites of a maximal disjoint family of these discrepancies cover all of them. Including bad sites, at most $v=p+k(4p+32z)$ sites therefore suffice for agreement with $L$.

For each vote search for a deletion of at most $v$ sites bringing its flattening rank to at most $r$. At each violation a nonsingular minor of order $r+1$ uses at most $k(r+1)$ sites. Branch on deleting one of them. Any feasible solution must hit that witness. On success keep the vote with all blocks touching deleted sites zeroed. On failure omit this vote. The special vote succeeds since its restriction away from the preceding cover equals a restriction of $L$, of rank at most $r$. In consequence the list consists of forms of rank at most $r$, and for **each** explanation at least one list member agrees with it off a set of size at most $w=2v$ that includes its bad sites.

## A comparison game

We need a single answer, although neither the good list member nor its exceptional sites are identified. Set $t=8r(kd+1)$. Compare two list members $C,D$, giving each a budget of $w$ site deletions. At a node, form a greedy matching of disjoint site tuples of block disagreement between $C$ and $D$ outside all deletions made so far. Fix all tie choices in advance. If it stops short of $t$, declare a draw. Otherwise retain the first $t$ tuples.

Write the tuples as pairs $(x_i,y_i)$ of left and right site tuples. For each choose scalar row and column coordinates in its disagreeing block on which the values differ. Use those $t$ row coordinates and $t$ column coordinates to form a square. The difference on this square has rank at most $2r$ and nonzero diagonal.

At least one player disagrees with the observation at more than $kdt$ positions of this square. Otherwise join two distinct indices whenever one of the two off-diagonal differences between the players is nonzero. This graph has at most $2kdt$ edges, hence has an independent set of size at least $t/(4kd+1)>2r$. For instance take vertices preceding all their neighbors in a random order and use convexity on degrees. The corresponding diagonal submatrix is invertible, impossible.

Choose one offending player by a fixed rule. That player must spend one unit deleting any one of the at most $kt$ sites of the tuples. If out of budget that player loses. The game is finite. Mark a candidate defeated if any opponent can force it to lose, computing this by backward induction. Return any undefeated candidate.

To justify this rule fix an explanation and a list member correct outside its set of at most $w$ sites. It can always avoid losing by spending only from that set. Indeed, if none of the $kt$ sites belonged to the set, its disagreements with the observation in the square would be bounded by $dkt$. All pairs $(x_i,y_j)$ are distinct tuples on this many sites or fewer and no corruption touches them. Thus being charged implies an unspent exception in the square. This proves existence of an undefeated candidate.

Against the good member for any given explanation, the returned candidate has a strategy avoiding loss by finite backward induction. Play the two nonlosing strategies together. The result must be a draw. Thus the two forms agree off the at most $2w$ deletions and the fewer than $kt$ sites of the final maximal matching. Adding the good member's exceptions gives at most $3w+kt$ sites for the asserted simultaneous guarantee. The depth is at most $2w+1$ with branching at most $kt$. All searches, list comparisons and rational programs therefore have the claimed parameter dependence. This proves the theorem.

The game is useful because charging all the possible exceptional indices to the length of the matching would multiply the initial error bound by another factor of the arity. Here only the depth depends on $w$.

## Lower bounds

For $d\ge1$ put $b=d\max(k_1,k_2)$ where $k_1,k_2$ are the two side sizes. Take $r$ disjoint groups. Within each group make $b$ disjoint tuples on each side, each tuple using one site of each corresponding slot. Use the indicator of the Cartesian products of the two lists within each group as the ideal, with zero observation. Its rank is at most $r$ and the error density condition holds. Indeed if $u$ left tuples and $v$ right tuples survive in a group, $uv\le d(k_1u+k_2v)$ by bounding the count on the side opposite the larger arity by $b$. The intersection of the sets surviving for this ideal and the zero ideal must hit no indicated entry. In each group the union of deletions must therefore meet all tuples of at least one side, costing at least $b$. One cost is at least $rb/2$. The $p$ term follows already from requiring deletion of the corrupted sites. Even without that requirement the same construction with one group of $p$ tuples per side works by corrupting one site of each left tuple. $\square$
