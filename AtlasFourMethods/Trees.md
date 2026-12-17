# When can a gracefully labelled forest be completed?

[ProofAtlas 479](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks whether every tree admits bijective labels from 1 to its order with distinct absolute edge differences. We solve a **fixed-label completion problem**. The tree shape may change when the joins are chosen. The general conjecture remains open.

The main distinction is between having one completion and being able to prescribe every graceful pattern of joining rows. Both questions reduce to looking for columns that separate two connected components. Even when no single column works everywhere, a determinant supplies a polynomial-time construction. Its coefficients also control the number of completions.

## The array

Use $m\ge2$ rows and $n\ge1$ columns numbered from zero. Give cell $(r,j)$ label $1+rn+j$. Write $p=\lfloor m/2\rfloor$. Pair row $r<p$ with $s=m-1-r$. In each pair place a forest on all $2n$ cells with edges from the first row to the second, realizing each signed offset

$$
j_{\rm second}-j_{\rm first}\in\{\pm1,\ldots,\pm(n-1)\}
$$

exactly once and no other offsets. Each pair has two components, possibly of different orders, counting isolated cells. If there is a middle row, place any graceful tree on its column indices. A column **separates** a pair if its cells lie in different components. Let $s_r$ count these columns for pair $r$.

A completion adds edges, keeping all labels and old edges, to make a graceful tree. A **pattern** is a tree on row numbers with differences $1,\ldots,m-1$. A lift adds one edge for each pattern edge, between those rows in a common column chosen separately for the edge. The lift must produce a tree. The pattern describes rows, which can each meet two components.

**Length accounting.** For row gap $g=m-1-2r$, the covered lengths are exactly the nonmultiples of $n$ in $((g-1)n,(g+1)n)$. Adjacent such bands meet only at an endpoint, and for odd $m$ the middle row fills the initial gap below $n$. Thus precisely $n,2n,\ldots,(m-1)n$ remain. All new edges must stay within columns. Contracting the original forest leaves $m$ vertices. The new edges must form a spanning tree there and use each row gap once. Conversely these two tests suffice.

## Two exact tests

**Theorem 1.** A completion exists exactly when $s_0>0$. Whenever one exists, the row star centered at zero lifts. If one component of pair $r$ contains $a_r$ cells of its first row and $b_r$ of its second row, the exact number of such star lifts is

$$
s_0 n^{m-2p}\prod_{r=1}^{p-1}
\left(a_r(n-b_r)+(n-a_r)b_r\right).
$$

**Proof.** Length $(m-1)n$ forces a join between the two outer rows. It closes a cycle unless its column separates them. After that join the outer pair is connected. Connect each inner row to row zero, picking its cell freely and using the matching column of row zero. The two cells chosen in each inner pair must hit distinct components, and that suffices. There are as many choices as the corresponding factor. This number is positive since if every cross-row choice met just one component, all cells would be in that component. The middle row, when present, offers $n$ choices. These choices are independent. ∎

**Theorem 2.** Every pattern lifts exactly when $s_r>0$ for all pairs. More precisely, for any pattern $H$, its number $L_H$ of lifts satisfies

$$
L_H\equiv n^{m-1-p}\prod_{r=0}^{p-1}s_r\pmod2.
$$

For the alternating path $0,m-1,1,m-2,\ldots$ the right side before reduction is the exact count.

**Proof.** The alternating path uses each gap once in decreasing order. It requires an internal join in every pair. Once these joins connect both components of each pair, the other edges link successive pairs and finally the middle row if present. Any column works for each of these remaining edges. This proves the exact count and necessity.

For sufficiency assign an indeterminate $t_j$ to each column. Let $P_j$ be the $m$ by $m$ matrix with column $r$ equal to the unit vector of the component containing $(r,j)$. Set $P=\sum_j t_j P_j$ and $T=\sum_j t_j$. Order rows and components by pairs. Each two-by-two block of $P$ has both column sums equal to $T$, hence determinant $T D_r$ where

$$
D_r=\sum_j \epsilon_{rj} t_j.
$$

Here $\epsilon_{rj}$ is $+1$ or $-1$ for a separating column, according to which component contains the first cell, and zero otherwise. A singleton block contributes $T$.

Orient $H$ arbitrarily and let $B$ be its row-vertex by edge incidence matrix. Erase the last component coordinate in $PB$, denoting this operation by a hat. Then

$$
\det\widehat{PB}=\pm T^{m-1-p}\prod_r D_r.
$$

Indeed the columns of $B$ form an integral basis of the coordinate-sum-zero lattice, by stripping leaves. Erasing a coordinate identifies that lattice with the standard lattice of rank $m-1$. The map $P$ acts by multiplication by $T$ on the quotient by the sum-zero subspace. Its determinant on the subspace is therefore $\det(P)/T$, yielding the identity.

Expand the left side by multilinearity in the edges. Each choice of a column per edge contributes the product of its selected variables times a reduced incidence determinant on components. The determinant is zero for a disconnected graph, by summing rows in a component away from the erased coordinate. For a tree it is $\pm1$ by leaf removal. Thus setting all variables to one and working modulo two gives the parity formula. Over the integers each nonempty set of separating columns makes $D_r$ a nonzero polynomial, so at least one choice succeeds. ∎

**Extraction.** Use $t_j=2^j$. The largest term of each nonzero signed sum dominates all earlier ones. Starting from the resulting weighted incidence columns, replace one at a time by an actual incidence column preserving full column rank. At least one replacement works by linearity of the determinant. There are at most $(m-1)n$ rank tests. Matrix entries have $O(n+1)$ bits, and minor bounds give polynomial bit complexity with fraction-free elimination. No search across all $n^{m-1}$ assignments is needed.

**Counting beyond parity.** For each set $S$ of permitted row gaps form the contracted multigraph of all candidate joins with gaps in $S$, restricting to the requested pattern if supplied. Keep parallel edges distinct. Write $K_S$ for a Laplacian cofactor determinant. The exact count is

$$
\sum_{S\subseteq\{1,\ldots,m-1\}}(-1)^{m-1-|S|}K_S.
$$

Indeed a reduced incidence matrix times its transpose gives the reduced Laplacian. Cauchy–Binet and the same incidence determinant test count spanning trees. Inclusion-exclusion retains precisely trees using all gaps, hence each once. Without a pattern this counts even completions whose row edges fail to form a tree.

## Prescribed trees of unequal orders

Here is a shape-level consequence. Let $H$ be **any** gracefully labelled tree on $0,\ldots,m-1$ and choose $n\ge5$. At every reflected pair of vertices independently, identify the vertices with the roots of either

* two stars of order $n$ rooted at their centers, or
* the following two rooted trees of orders $n+1$ and $n-1$, in either order.

The larger tree has two paths of length two starting at its root, disjoint except at the root, plus $n-4$ additional leaves there. The smaller has a single such path and $n-4$ additional leaves at its root. If there is a middle vertex, attach a star of order $n$ there by its center. **Every resulting tree is graceful**, with the old vertex $r$ receiving $1+rn$.

**Proof.** In the following lists $(i,j)$ joins first-row column $i$ to second-row column $j$. Two stars use $(0,i),(i,0)$ for $1\le i<n$. The unequal pair at width five uses, in increasing order of signed offset,

$$
(4,0),(3,0),(4,2),(2,1),(0,1),(1,3),(0,3),(0,4).
$$

From the first zero one reaches second-row columns $1,3,4$, with one further neighbor on each of columns $1,3$. From the second zero one reaches first-row columns $4,3$, with one further neighbor on column $4$. Extend by $(0,i),(i,0)$ for $5\le i<n$. These add a leaf to each root and supply the new offsets. Swapping rows exchanges the roles. In every case the two roots are exactly the two cells in column zero. Use column zero for all edges of $H$. Contracting the attached trees recovers $H$, and length accounting proves gracefulness. ∎

## Witnesses and obstructions

With $m=n=4$, take the two pairs below from outside in.

```json
{"kind":"trees","width":4,"count":true,"pairs":[
  [[3,0],[2,0],[1,0],[0,1],[1,3],[0,3]],
  [[3,0],[2,0],[1,0],[1,2],[0,2],[0,3]]
]}
```

The separating columns are respectively $\{2\}$ and $\{1\}$. There is no common choice. Every pattern nevertheless lifts. There are 22 unrestricted completions, of which four lift the alternating path. The tests independently enumerate joins.

The two theorems differ at every width $n\ge7$. Start with the following pair at width seven.

$$
(6,0),(5,0),(6,2),(4,1),(2,0),(4,3),
(3,4),(1,3),(1,4),(2,6),(0,5),(0,6).
$$

The columns $\{0,2,5,6\}$ in both rows form one tree, and $\{1,3,4\}$ in both rows form another, as inspection of the edges shows. Neither tree meets the other. Adding $(0,i),(i,0)$ for $7\le i<n$ keeps both cells of each new column in the first component. No column separates. This pair obstructs any completion in the outer position. Place it inside an outer pair of stars instead, and a completion exists while the alternating path cannot lift.

## Replay and scope

Call `trees.solve(spec)` with the JSON example above. Pair indices start at zero. An optional `middle` array of column edges inserts a middle row. A supplied `pattern` array of row edges requests the universal construction, using the least common separating column when available and determinant rounding otherwise. Without a pattern the solver constructs the row star when possible. Returned tree and join endpoints are **one-based labels**. The flag `completable` always concerns unrestricted completion. With a pattern and `universal=false`, the construction gives no witness. Set `count=true` to decide that particular pattern by its exact count, at exponential cost in the number of rows. Counts refer to distinct edge sets on fixed labels.

For inverse search on a small two-row forest, try `{"kind":"trees","width":3,"shape":[[0,1],[0,2],[1,0],[2,0]]}`. Here each row has its own vertex numbering. The engine's graph elimination routine assigns column variables forming a permutation on each row. Each edge receives an offset variable linked to its endpoints by subtraction. Pairwise inequalities among offsets force the entire signed list. Every valid columning extends uniquely to the offset variables, proving the reported count of eight in this example once the finite tables are checked. This search can be expensive. Run `python test_trees.py` to compare small instances with direct enumeration.

For context see Mavronicolas and Michael, [A Substitution Theorem for Graceful Trees and its Applications](https://www.cs.ucy.ac.cy/~mavronic/pdf/GRACEFUL.pdf), on combining compatible gracefully labelled pieces, and Fang, [A Computational Approach to the Graceful Tree Conjecture](https://arxiv.org/abs/1003.3045). The results above concern a particular array of forests and row-pattern lifting. They require no separate graceful labellings of the two components. No priority claim is made. A proof of the full conjecture would still need to handle arbitrary prescribed tree shapes. A failed completion here only rules out the specified data.

