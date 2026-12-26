# Canonical forms under switching

These transfers use the conditional graph canonization bound in [Theorem 4](README.md). They require no supplied decomposition or switching function.

## 1. Finite groups and arbitrary support

Fix a finite group $A$ of order $a$ with a fixed ordering of its elements. On a simple undirected graph with fixed vertex colors attach gains $g_{ij}\in A$ to oriented edges with $g_{ji}=g_{ij}^{-1}$. Allow vertex permutations and independent choices $s_i\in A$ taking the gains to

$$g'_{\pi i,\pi j}=s_i g_{ij}s_j^{-1}.$$

For a cut $X,Y$ let $P_c(X,Y)$ be the binary indicator matrix for forward gain $c$, with absent edges zero in every matrix. Measure a tree by the maximum over its cuts of the sum of the binary ranks of the $P_c$. Reversing a cut has no effect. Let $r$ be the minimum over all subcubic leaf trees **and all switches**. Set it to zero on at most one vertex.

**Theorem 1.** Canonical representatives and witnessing switches are fixed-parameter tractable in $(a,r)$, including for noncommutative groups. Only the group and input gain graph are needed.

*Proof.* Replace each vertex by a colored hub with $a$ adjacent points indexed by $x\in A$, the points all of one new color. Within that fiber encode the directed relations $x\mapsto xc$ for every $c$ by length-three paths with two new internal vertices colored by $c$ and position, one path per ordered occurrence. For $c=1$ omit the identity relation. Thus any fiber bijection must commute with right multiplication, hence is precisely left multiplication by some $s_i$. Across each edge join $(i,x)$ to $(j,y)$ exactly when $x=g_{ij}y$. The reverse convention agrees. The resulting colored graph realizes exactly the required equivalences, with unique extensions to path interiors.

For a union of whole fibers the crossing matrix, after discarding zero rows and columns, is given by the sum of $P_c\otimes L_c$, where $L_c$ is the permutation matrix of left multiplication by $c$. Its rank is at most $ar$. Here we use an optimizing switch and tree solely in the proof. The encoded graphs before and after switching are isomorphic. Replace each leaf by a binary tree on its gadget. An internal gadget cut has one side of size at most $1+a+2a(a-1)$. Consequently the encoded rank-width is at most the maximum of this quantity and $ar$.

Apply Theorem 4. In the canonical copy order hubs by position. In each fiber use its first point as the identity and recover all other coordinates by right multiplication. Read the gains from the matchings. This gives a canonical member of the original equivalence class, and following the returned point bijections recovers the switches. $\square$

## 2. Binary Seidel switching with unbounded switching sets

Here all unordered pairs carry bits, and switching replaces $A_{ij}$ by $A_{ij}+s_i+s_j$ over the binary field. Let $w$ minimize ordinary graph rank-width over the switching class. A direct cut comparison loses at most two ranks. The following normalization also removes all switching choices once a single vertex is specified.

**Theorem 2.** A canonical representative with witnesses for switching and permutation can be found using at most $n$ canonizations of pointed graphs of width at most $w+1$.

*Proof.* For each point $p$ isolate it by setting $s_i=A_{ip}$ and $s_p=0$. On other pairs the normalized bit is $A_{ij}+A_{ip}+A_{pj}$. This is invariant under all switches since each added variable occurs twice. Mark $p$ and canonize. Take the least pointed result and forget the mark. Equivalent inputs have identical lists up to permutation, and the output belongs to the input class. The selected point and labeling provide the witness.

Work in a minimum-width representative and its tree. On a cut $X,Y$ with $p\in Y$, add column $p$ of the crossing matrix to every other column. Then add the all-ones column vector times the row $(A_{pj})_{j\in Y}$, and clear column $p$. This gives exactly the pointed cut and increases rank by at most one. Thus in fact every pointed instance has width at most **$w+1$**. For the zero-vertex graph use the empty form. $\square$
