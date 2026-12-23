# Extensions surviving the minimal search

Use the notation of [the recurrence theorem](Minimal.md). In particular the input is nonuniversal and has unbounded clique-width, and $\mathcal D$ is the hereditary family of eventually occurring matrix patterns. Its matrices are viewed as bipartite graphs with sides marked.

## Simultaneous independent extensions

For every pattern $H\in\mathcal D$ on $r$ vertices, and every positive integer $t$, some pattern of $\mathcal D$ contains a copy of $H$ and $t$ pairwise disjoint sets of $r$ additional vertices, each giving a nonsingular binary adjacency block against this **same** copy of $H$. In the bipartite convention this supplies simultaneous extensions on both sides. In particular any nonzero binary sum of the rows of the old adjacency matrix extended to the new positions is detected in each set.

To prove this, the empty case being trivial, work on the unbounded-width sequence $G_n$ from the recurrence argument. Use all checks $u$ with support size at most $r$ and with adjacency image of weight at most $tr$. Both the image and the resulting parity test are MSO-definable by bounded enumeration. For each $n$ choose an information set $R_n$ for the kernel of the checks as in [the principal reduction](Critical.md). No nonzero checked vector can be supported on $R_n$. Indeed it would vanish as a functional on every possible assignment of bits there by surjectivity of the restriction of the kernel.

The induced graphs on $R_n$ have widths tending to infinity. Otherwise the principal reduction on a bounded-width subsequence contradicts nonuniversality. Since the stages in the recurrence argument are hereditary, their avoidance bounds apply to these induced graphs. Thus all sufficiently late $R_n$ contain $H$. Fix such a copy. Outside the copy and any $j<t$ sets already chosen, the columns of adjacency to this copy must span the full space of dimension $r$. Otherwise a nonzero annihilator supported on the copy has adjacency image of weight at most $(j+1)r\le tr$, contrary to the check exclusion. Take a basis of these columns and repeat. The total number of positions is fixed, so some resulting pattern occurs infinitely often and hence belongs to $\mathcal D$.

This proof needs information sets only in the original matrices. It does not presume that the property of having a bounded-weight image passes back from a restriction.

## A consequence for the antichain case

The eventual family has unbounded linear rank-width by [the local test](Layouts.md). Suppose it has bounded clique-width. Then it has unbounded linear clique-width as well. In a linear expression with $q$ labels, at any stage equal labels on already created vertices ensure identical final neighborhoods among future vertices. Thus the creation order has cut-ranks at most $q$.

Apply [Bojańczyk and Ohlmann, Theorem 1.1 and Corollary 1.2](https://arxiv.org/abs/2501.17556) to the underlying graphs of the eventual family, forgetting the side marks. They contain a full family of tree patterns from that theorem and MSO-transduce every finite tree. Moreover, for any fixed finite list of trees, fixed color bound, fixed deletion budget and fixed width threshold, every sufficiently late witness has the following property. After those deletions and any such row and column colorings, one color rectangle exceeds the threshold and supplies **all** the listed trees by one fixed transduction, allowing separate parameter choices for different outputs.

Indeed choose a finite pattern from the eventual family witnessing each tree output, apply the recurrence theorem to this finite list, and allow an initial unary restriction selecting each pattern inside the rectangle. The transduction itself is independent of the list. The same reasoning permits each pattern to be enlarged first by any prescribed number of the independent extensions above.

Consequently a sufficient test for universality is to exclude both the minimal unbounded families described in the recurrence theorem and the infinitely based bounded-width families satisfying these stronger conditions. The tree consequence alone cannot imply universality, since finite trees themselves have bounded clique-width.
