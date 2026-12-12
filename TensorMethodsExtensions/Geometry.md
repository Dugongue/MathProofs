# Weighted products of diagonal tensors

The [row degree bound](../TensorMethodsApplications/Geometry.md) extends to arbitrarily many labels. One needs a branching statistic because the suffixes of different slices may have different shapes.

## Finite comparison

Fix a field, $k$ labels with sizes at most $N$, and a nonempty family of allowed partitions of the $2k$ slots. For a nonzero weight array $W$, form

$$T_W(x_1,y_1,\ldots,x_k,y_k)=W(x_1,\ldots,x_k)\prod_{i=1}^k[x_i=y_i].$$

Let $C(W)$ be the fewest summands needed, where each summand factors across the blocks of one allowed partition. Different summands can use different partitions. Let $P(a_1,\ldots,a_k)$ be the same cost for the all-ones weight with these label sizes. The underlying partition rank is subadditive under addition of tensors of the same format and does not increase under independent linear maps on slots.

After fixing any first $j-1$ labels to individual values, flatten the remaining array with label $j$ indexing rows and the remaining labels together indexing columns. Let $r_j$ be the maximum of these ranks over the prefix choices, and set

$$R=\prod_{j=1}^{k-1} r_j,\qquad L=1+\lfloor\log_2 N\rfloor.$$

Each $r_j$ is bounded by the rank of the full flattening across the first $j$ labels versus the rest, since fixing the earlier labels selects rows.

Define $H(U;a)$ on a suffix array $U$ and a prefix $a$ of **sizes**. Here $U$ is obtained by fixing the earlier labels of $W$. Assign zero to an empty support. With one label left use $P(a,d)$, where $d$ is the number of nonzero entries of $U$. Otherwise, for every $p$ from one to the current label size, compute

$$h_p=\text{the }p\text{-th largest among }\{H(U_i;(a,p))\}_i,\qquad H(U;a)=\max_p h_p.$$

Here $U_i$ is slice $i$ along the next label. Equal scores retain their multiplicities. Let $A=H(W;())$.

**Theorem.** For any such partition family,

$$\boxed{A/R\le C(W)\le L^{k-1} R A.}$$

**Proof.** At each node compare $H(U;a)$ with the cost of $U$ replicated along the preceding labels of sizes $a$. In the last label, deleting zero positions and rescaling nonzero weights gives equality with $P(a,d)$, since the operation is reversible by zero padding and inverse scaling.

For the lower bound choose a maximizing $p$ and retain $p$ slices with scores at least $h_p>0$. Repeatedly remove an actual basis of the remaining slices until none remain. Each group has at most $r_j$ members. A slice $v$ in the final group belongs to the span of each earlier group. Make $p$ copies of $v$ by using up to $r_j$ copies per group. The resulting transformation on label $j$ is a sum of at most $r_j$ weighted partial permutations. In each group assign the coefficient mapping basis vector $b$ to copy $c$ to layer $(c-b)\bmod r_j$, numbering both from zero. Sources and destinations of different groups are disjoint. A weighted partial permutation $B$ on a label can be implemented on its paired slots by $B$ and its zero-one support matrix, preserving the diagonal. Thus replicating $v$ costs at most $r_j$ times the node cost. Apply induction to $v$ with enlarged prefix $(a,p)$.

For the upper bound start with all slices. While $s$ remain, put $p=\lfloor s/2\rfloor+1$. At most $p-1$ of the original slices have score $H(U_i;(a,p))>H(U;a)$. Remove a group of $s-p+1\le p$ slices with scores at most $H(U;a)$. There are at most $L$ groups, since the remaining count halves each time. Choose a basis from each group. Expanding the group in this basis needs at most $r_j$ replicated basis slices, each on $p$ labels with unused positions zeroed. Indeed, each basis slice receives a vector of expansion coefficients over the group, implemented by diagonal scaling of one paired slot and injection of both slots. Apply induction to each replicated basis slice, then sum. This proves both bounds. For $k=2$ the score specializes to the row degree formula.

## A density lower bound for fully split cuts

Now require every allowed partition to be a bipartition separating the two slots of **every** label. For fixed $k$, the Euclidean price argument of [Lemma A.1 on restricted partition rank](https://hexagonmath.org/pdf/2611.01470v1#page=5), based on [Euclidean tensor geometry](https://github.com/openai/math/blob/main/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf), yields

$$\log_N P(a_1,\ldots,a_k)\ \ge\ \sqrt{\sum_j(\log_N a_j)^2}-o(1).$$

Use one orthogonal unit vector per pair. Every cut vector has coordinates $\pm\log_N a_j$. The lemma's price proof applies directly to these wires, with no conversion from larger diagonal blocks. Uniformity follows by taking a subsequence on which all the exponents converge, using the same price argument with the limiting widths. Zero widths can be discarded by restricting the corresponding label to a singleton.

Let $B$ be the same recursion with terminal score $\prod a_i$ on a completed size tuple in place of $P$. Since maxima and order statistics commute with monotone functions, Cauchy–Schwarz gives $A\ge B^{1/\sqrt k}N^{-o(1)}$. Write $S=|\operatorname{supp}W|$ and $H_N=\sum_{p=1}^N1/p$. Then $B\ge S/H_N^{k-1}$. Indeed, the product score factors out the prefix product, so the remaining recursion takes $\max_p p b_{(p)}$ on decreasing child scores. This is at least $\sum_p b_{(p)}/H_N$. Induct from the terminal support counts.

Combining the estimates gives

$$C(W)\ \ge\ R^{-1}\left(S/H_N^{k-1}\right)^{1/\sqrt k}N^{-o(1)}.$$

Thus for $S=N^{k-o(1)}$ and $R=N^{o(1)}$ the cost is at least $N^{\sqrt k-o(1)}$. This is a lower bound, with no claim of a matching upper exponent for $k>2$.

**Example.** Over characteristic two let three labels be nonzero binary $m$-vectors, $N=2^m-1$, and take $W(x,y,z)=\sum_{h=1}^m x_h y_h z_h$. The relevant ranks are at most $m$. For each $x$, at least half the $y$ have an overlapping one, and for each such pair exactly $2^{m-1}$ choices of $z$ give one. Hence even allowing all four fully split cuts, the six-slot weighted tensor has cost at least $N^{\sqrt3-o(1)}$ conditional on the geometric input. The weight itself is a sum of just $m$ simple products.

**Scope.** The finite comparison uses only linear algebra. It reduces weighted questions to the unweighted values $P$ without assuming an algorithm for them. The cited [restricted partition rank paper](https://hexagonmath.org/2611.01470v1) studies products of diagonal tensors. A search for weighted variants and higher crossing bounds did not settle the priority of the recursive comparison.
