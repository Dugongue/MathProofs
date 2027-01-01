# Exact graph comparison from the support of a fractional isomorphism

Let $G,H$ be finite simple graphs of the same order with adjacency matrices $A,B$. Allow a fixed list of prescribed vertex pairs, or pins. A feasible matrix $X$ is nonnegative, doubly stochastic, satisfies $AX=XB$ and has entry one on every pin. Use rows for $G$ and columns for $H$. A true pinned isomorphism always gives such a matrix.

The following observation turns fractional information into an exact counting procedure when few edges remain after block complementation. It also explains when a positive-support matching can be used without any further search.

## The support and the residual graphs

Partition the bipartite support of $X$ into connected components $(L_i,R_i)$, with the two parts in the respective graphs. For $i\le j$ write $e_{ij}$ for the number of edges between $L_i,L_j$, counting an internal edge once. Put $N_{ij}=|L_i||L_j|$ for distinct parts and $N_{ii}=\binom{|L_i|}{2}$. Define

$$
 h=\sum_{i\le j}\min(e_{ij},N_{ij}-e_{ij}).
$$

Use corresponding parts as distinct named colors. In both graphs complement the block $i,j$ if $2e_{ij}>N_{ij}$, keeping loops absent. Remove all isolated vertices of the resulting graphs to obtain colored graphs $G',H'$. Write $a_i,b_i$ for the respective numbers removed from the two parts of color $i$.

**Theorem.** The two residual graphs have $h$ edges each and at most $2h$ vertices each. The number of isomorphisms carrying every $L_i$ to $R_i$ is zero if any $a_i\ne b_i$. Otherwise it is

$$
 \left(\prod_i a_i!\right)\,|\operatorname{Iso}_{\rm col}(G',H')|.
$$

All maps counted extend the pins. If the support of $X$ contains the graph of every pinned isomorphism, the formula counts *all* pinned isomorphisms. Such an $X$ can be found deterministically in polynomial time whenever the fractional problem is feasible. Infeasibility certifies nonisomorphism with the stated pins.

**Proof.** All row mass from $L_i$ goes into $R_i$ and fills it, so the two parts have equal size. In indicator notation $X1_{R_j}=1_{L_j}$ and $1_{L_i}^{\top}X=1_{R_i}^{\top}$. Consequently

$$
 1_{L_i}^{\top}A1_{L_j}
 =1_{L_i}^{\top}AX1_{R_j}
 =1_{L_i}^{\top}XB1_{R_j}
 =1_{R_i}^{\top}B1_{R_j}.
$$

This counts edges once across parts and twice inside a part. Thus the block sizes and edge counts agree on the two sides. Complementation uses the same mask, giving the stated edge and vertex bounds. The mask is fixed by every color-respecting bijection, so applying it on both sides preserves and reflects isomorphism. Each residual isomorphism extends by any bijections on the removed vertices within corresponding parts. Pins lie in singleton components by the row and column sums.

For coverage, maximize each entry separately over the rational feasible polytope and average one optimum matrix per entry. Every entry positive in any feasible matrix remains positive in the average. This includes every entry used by any true isomorphism. The polytope is bounded, the constraints have polynomial bit size, and the polynomially many rational linear programs and averaging require only polynomial bit complexity. Handle empty graphs directly. $\square$

Hence exhaustive comparison on at most $2h$ vertices gives exact pinned counting and witness recovery in $(2h)!\operatorname{poly}(n)$ time for the support so obtained. The sizes and factorials have polynomial bit length. No small bound on $h$ is assumed for arbitrary graphs.

### Why the same mask also minimizes every vertex degree

For each pair of components the original bipartite block is biregular, and the internal blocks are regular. To see this, transpose the intertwining identity to get $X^\top A=BX^\top$. Thus $A$ commutes with $XX^\top$. The fixed vectors of $XX^\top$ are precisely those constant on every $L_i$. Indeed this matrix is stochastic, and its undirected positive support connects the row vertices within each component by successive two-step paths. At a maximum a fixed vector must have the same value at every positive neighbor. Now $A1_{L_j}$ is fixed, which gives regularity on every source part. The same argument applies on the target.

In each block the degree at every incident vertex is therefore the same fraction $e_{ij}/N_{ij}$ of its possible neighbors, omitting empty blocks. The chosen mask minimizes the contribution to every incident degree simultaneously. Consequently among all independent whole-block complements it minimizes the maximum degree too. This permits the use of bounded-degree GI when the residual degree is small even if the edge parameter is large.

## Uniform blocks and an inexpensive test

If each $L_i$ consists of twins, meaning that every two of its vertices have equal neighbors outside the pair, then all blocks are empty or full. This is exactly the case $h=0$. A feasible $X$ then gives an isomorphism by arbitrary within-part bijections. With the coverage condition the number of pinned isomorphisms is exactly $\prod_i |L_i|!$. Coverage matters. For instance the identity matrix on an empty graph restricts every part to a singleton even though every permutation is an automorphism.

One can also obtain a covering matrix from simultaneous stable color refinement with matching color multiplicities and equal per-color neighbor counts. Start from common colors with one distinct color per pinned pair and refine on the disjoint union, retaining the old color at every step. A mismatch excludes isomorphism. On matching cells take the uniform matrix within corresponding cells and zero elsewhere. The row and column sums are one. For a vertex of color $i$ and a target vertex of color $j$, the two entries of the intertwining identity are the neighbor count from $i$ to $j$ divided by the size of $j$, and the reverse count divided by the size of $i$. They agree by double counting. Every pinned isomorphism respects the colors.

For finite checks, consider all 1,253 unlabeled graphs on zero through seven vertices in the NetworkX graph atlas. Testing each graph against itself, ordinary stable refinement gives only singleton cells on 162 graphs and gives twin cells on 824. Allowing at most one vertex to receive a unique initial color raises these counts to 594 and 1,216 respectively. For the latter test, choose a successful root if one is needed. Count its possible images by comparing the rooted stable cell data, then multiply by the product of the cell factorials for the rooted graph. These counts agreed with direct enumeration of automorphisms for all 1,216 successes. The full residual formula also reproduced the automorphism counts on all 1,253 graphs with no pins. Unrooted stable cell data gave 1,227 distinct signatures and left 26 unordered pairs of distinct atlas graphs with the same signature. The colored residual test rejected all 26. These checks concern small graphs only.

## Relation to prior work

This is an informal deduction from classical fractional isomorphism and color refinement. See [Arvind, Köbler, Rattan and Verbitsky](https://arxiv.org/abs/1502.01255) for the broader theory, [Atserias and Maneva](https://eccc.weizmann.ac.il/report/2011/077/) for lifted systems, and [Luks](https://doi.org/10.1016/0022-0000%2882%2990009-5) for bounded-degree comparison. Josh Liebow-Feeser’s [positive-support matching](https://github.com/joshlf/pnp/blob/b20e079cf7be3b2b2c3eb708b9ae621c77968c91/PNP/AtseriasManevaSAToCountingLogicSandwich.lean#L273) and [conditioned matrix](https://github.com/joshlf/pnp/blob/b20e079cf7be3b2b2c3eb708b9ae621c77968c91/PNP/TW23WLProtectionAndCFICPLowerTheorem.lean#L100-L110) motivated the extraction question. The proof above needs only the stated matrix conditions. No novelty claim is made for block complementation or the underlying refinement algorithms.
