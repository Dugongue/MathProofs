# Intrinsic dimension compression for sparse tensors

**Consequence for matrices.** For symmetric bilinear blocks of **unrestricted** site dimensions, the optimal worst-case equivariant principal loss under $p$ whole-site corruptions, arbitrary diagonal errors and a $d$-degenerate graph of remaining off-diagonal errors is
$$
 \Theta\left(r(d+1)+p+\frac{rp+r^2 d}{k+1}\right)
$$
at ideal rank $r\ge1$ and output rank $r+k$, for every integer $k\ge0$. The deterministic upper bound now takes $f(r,p,d)N^{O(1)}$ operations over perfect fields, including inverse Frobenius in positive characteristic. This gives fixed-parameter bit time over the rationals and explicitly represented finite fields. The lower bound already holds on scalars over every field.

The point is to remove the dimension parameter from [the rank tradeoff theorem](../SharpDegenerateTradeoff/README.md). The compression itself works over **arbitrary** fields in polynomially many exact operations. It simultaneously controls the local dimensions of noisy observations and of new hidden ideals. It need not find any ideal or identify the genuine errors.

## 1. A linear program for retaining whole blocks

First allow a general incidence system. Every observation $e$ uses a nonempty set of sites $I_e$ and supplies a subspace $U_{ie}$ at each participating site $i$. Incidences can have repeated supports. Suppose that after ignoring observations touching at most $p$ corrupt sites and some further bad observations, the remaining subspaces at each site together span dimension at most $r_i$. Suppose the further bad observations can be assigned to participating sites, at most $d$ per site. Neither the assignments nor the low-dimensional spans are given.

For a permutation $\pi$ of the observations incident to $i$, let $g_{ie}(\pi)$ be the increment of span dimension when adjoining $U_{ie}$ in this order. Use rational variables between zero and one: site costs $x_i$, incidence costs $f_{ie}$, and retention scores $t_e$. Require
$$
 \sum_i x_i\le p,\qquad \sum_{e\ni i}f_{ie}\le d,\qquad
 1-t_e\le\sum_{i\in I_e}(x_i+f_{ie}),\qquad
 \sum_{e\ni i} g_{ie}(\pi)t_e\le r_i \quad\text{for every }i,\pi .
$$
Here $e\ni i$ means $i\in I_e$. Indicators of the hidden choices are feasible. Even when bad observations precede retained ones in the order, the increments of the retained observations sum to at most their rank by diminishing returns.

The order constraints have polynomial-time separation. A maximizing order sorts the scores in decreasing order. Indeed express the weighted sum as a sum of score gaps times the total increments assigned to the corresponding upper level sets. Each such total is bounded by the rank of its set, with equality in sorted order. This is the greedy rule for a polymatroid.

Choose the unique lexicographically max-min point on all variables as in [fractional sparsity testing](../PolynomialLossEquivariantRecovery/README.md). Repeatedly maximize the minimum unfixed variable and freeze every coordinate forced to equal that bound on the resulting feasible set. At least one is forced by averaging. The final point is a vertex after imposing its weak coordinate order, since successive optima force both endpoints of any midpoint decomposition respecting the order. This bounds all frozen values by polynomial bit length using determinants, even with many order constraints. Standard rational linear programming by separation therefore gives a polynomial algorithm. The point is intrinsic under all permutations preserving the incidences and ranks.

Fix $0<\alpha<1$ rational and let $h=\max_e |I_e|$, with the empty instance trivial. Remove sites with $x_i\ge(1-\alpha)/(2h)$, costing at most $2hp/(1-\alpha)$. Among observations still present keep those with $t_e\ge\alpha$. Then

- the retained subspaces at $i$ span dimension at most $r_i/\alpha$, by placing them first in its order constraint,
- in any set $X$ of surviving sites the number of newly rejected observations entirely inside $X$ is at most $2d|X|/(1-\alpha)$, since each consumes more than $(1-\alpha)/2$ in incidence costs.

All subspaces obtained by taking the retained spans are covariant under independent invertible coordinate changes. This proves the selection rule.

## 2. Applying the rule to symmetric blocks

Use one observation per unordered pair of distinct sites. At each endpoint take the column image of the observed block into its dual space, using the transpose at the opposite end. For a symmetric rank-$r$ ideal all clean images at a given site lie in the projection of its global column space. The error edges can be assigned by a degeneracy orientation. Apply Section 1 with $\alpha=1/2$. Remove at most $8p$ sites. Write $W_i$ for the retained span in the dual at site $i$, of dimension at most $2r$.

Zero the diagonal blocks and rejected pairs, leaving all other observed blocks unchanged. Every resulting block belongs to $W_i\otimes W_j$ by its two image conditions, so this is an observation on the smaller site spaces $W_i^*$. Choose arbitrary bases there. If a site has dimension zero, keep its zero space with its label, or omit it temporarily and restore it with zero blocks.

For each actual explanation restrict the ideal to the surviving sites and apply any linear retractions onto $W_i$ in the dual slots. The projected ideal has rank at most $r$. Every clean retained block survives exactly. On surviving uncorrupted sites the union of original errors and new rejections has at most $5d|X|$ edges on any induced set $X$, hence is $10d$-degenerate. The original and embedded projected ideals also agree off this union, allowing arbitrary diagonals.

Their difference has rank at most $2r$. It vanishes on a principal square missing at most $p+4r(20d+1)$ further sites. Indeed ignore corruptions, choose a maximal matching of nonzero blocks allowing loops, and select one nonzero scalar entry per block. For $l$ selections at most $10dl$ unordered pairs can have nonzero cross entries, by counting edges on at most $2l$ endpoints. An independent subset of size at least $l/(20d+1)$ gives an invertible diagonal minor. Removing the matched endpoints suffices. This also covers zero-dimensional compressed sites, where the embedded prediction is zero.

Run [the bounded-dimension theorem](../SharpDegenerateTradeoff/README.md) with dimension bound $2r$, error parameter $10d$ and unchanged $r,p,k$. Embed its output by the inclusions of the $W_i$, zeroing blocks at removed sites. Rank does not increase. The arbitrary bases have no effect by equivariance, and the retractions occur only in the proof. The extra loss is $O(p+r(d+1))$, absorbed by the stated bound. For zero spaces omitted temporarily, extend the projected ideal and prediction by zeros in the comparison. The [lower bound](../DegeneracySymmetryGap/README.md) proves optimality.

For rational data the basis construction can use original independent columns. Expressing blocks in them and embedding the output use rational linear algebra of polynomial bit growth by minors. The linear program involves only dimensions and incidences. Thus the bit implementation of the bounded-dimension theorem applies.

## 3. Tensor transfer

Take $h\ge2$ ordered slots with disjoint site sets. Each site has its own local space, with tensor blocks in the product of the corresponding duals. Suppose the ideal has singleton flattening ranks at most $r$, and has rank at most $s$ on one specified nontrivial bipartition. Allow $p$ corrupted sites and at most $d|X|$ erroneous blocks entirely inside any set $X$ of uncorrupted sites, for integer $d\ge0$.

There is an equivariant reduction to local dimensions at most $2r$, retaining the same ideal rank caps on **every** prescribed cut, the same corruption budget, and error density at most $5d$. Any equivariant recovery on this reduced instance lifts with extra site loss at most
$$
 4hp+p+2hs(10hd+1).
$$

Indeed assign erroneous tuples to incident labels with capacity $d$ by Hall's theorem on $d$ copies of the labels: any subfamily is contained in its own union, so the density hypothesis gives the neighborhood inequality. At each label of a tuple use the corresponding singleton image space of the observed block in Section 1. The clean span bound follows from the global singleton flattening. Take $\alpha=1/2$, discard high-cost labels and zero rejected blocks. As before the retained blocks belong to the product of the retained image spaces, by extending bases in each slot. Project any ideal using retractions. On each cut this amounts to applying maps on the two sides, so even additional rank bounds hold simultaneously.

On uncorrupted surviving sites the difference between the old ideal and the embedded projection has support density at most $5d$ and rank at most $2s$ on the designated cut. Choose $l$ nonzero blocks in a maximal site-disjoint matching and a nonzero scalar entry in each. A cross entry on that cut combines the first side of one tuple and the second side of another. The ordered pair is determined by the resulting tuple since the matched tuples are disjoint and both sides nonempty. Hence at most $5dhl$ pairs conflict. The independent-set argument gives $l\le2s(10hd+1)$. Removing every site of the matching costs at most $2hs(10hd+1)$. Adding the initial omissions and corruptions proves the transfer. $\square$
